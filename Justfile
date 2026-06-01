[group("test")]
clean-test-projects:
    rm -rf test

[group("test")]
create-test-projects: clean-test-projects
    mkdir -p test

    # Without packages
    copier copy . test/without-packages --trust \
        --data packages=""
    direnv allow test/without-packages

    # With packages
    copier copy . test/with-packages --trust \
        --data packages="cowsay"
    direnv allow test/with-packages

    # Via nix run
    nix run "." -- copy test/nix-run --trust \
        --data packages="cowsay"
    direnv allow test/nix-run


[group("test")]
test-with-packages: create-test-projects
    direnv exec test/with-packages cowsay "Hello!"
    direnv exec test/nix-run cowsay "Hello!"

[group("test")]
run-tests: \
        clean-test-projects \
        create-test-projects \
        test-with-packages
