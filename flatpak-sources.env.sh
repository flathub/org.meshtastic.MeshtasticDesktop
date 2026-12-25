# Build commands for the flatpak-builder module that stages flatpak-sources.json. The two directories are written to
# during the build, so they must live in the build directory, as the staged sources do. JAVA_HOME must name a JDK of
# the module's major version: otherwise the Toolchain fetches its JDK feed and a JDK from the network.
export JAVA_HOME='/usr/lib/sdk/openjdk25/jvm/openjdk-25'
[ -x "$JAVA_HOME/bin/java" ] || { echo "JAVA_HOME=$JAVA_HOME has no bin/java: add the JDK SDK extension" >&2; exit 1; }
export KOTLIN_CLI_NO_WELCOME_BANNER=1
export KOTLIN_CLI_BOOTSTRAP_CACHE_DIR="$PWD"/'toolchain-cache/bootstrap'
export KOTLIN_SHARED_CACHE_DIR="$PWD"/'toolchain-cache/shared'
# Then run the packaging command the sources were generated from, for example:
#   ./kotlin package -m desktopApp -f executable-jar
