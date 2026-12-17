set dotenv-load

tools := ".tools"
cp := tools / "tla2tools.jar" + ":" + tools / "CommunityModules-deps.jar" + ":" + justfile_directory() / "lib"

default:
    @just --list

# Download tla2tools and CommunityModules into .tools
setup:
    mkdir -p {{tools}}
    curl -fsSL -o {{tools}}/tla2tools.jar https://github.com/tlaplus/tlaplus/releases/latest/download/tla2tools.jar
    # curl -fsSL -o {{tools}}/CommunityModules-deps.jar https://github.com/tlaplus/CommunityModules/releases/latest/download/CommunityModules-deps.jar

# Create dayNN/ from the template
new day:
    #!/usr/bin/env bash
    set -euo pipefail
    d=$(printf "day%02d" {{day}})
    D=$(printf "Day%02d" {{day}})
    [ -e "$d" ] && { echo "$d already exists"; exit 1; }
    mkdir -p "$d"
    sed "s/DayXX/$D/" template/DayXX.tla > "$d/$D.tla"
    cp template/DayXX.cfg "$d/$D.cfg"
    touch "$d/sample.txt"

# Run a day against input.txt, or another file in its folder (e.g. sample.txt)
run day file="input.txt":
    #!/usr/bin/env bash
    set -euo pipefail
    d=$(printf "day%02d" {{day}})
    D=$(printf "Day%02d" {{day}})
    awk 'BEGIN { numeric = 1 }
         { line[NR] = $0; if ($0 !~ /^-?[0-9]+$/) numeric = 0 }
         END {
           print "---- MODULE Input ----"
           print "Lines == <<"
           for (n = 1; n <= NR; n++) {
             v = line[n]
             if (!numeric) { gsub(/\\/, "\\\\", v); gsub(/"/, "\\\"", v); v = "\"" v "\"" }
             printf "%s  %s", (n > 1 ? ",\n" : ""), v
           }
           print "\n>>"
           print "===="
         }' "$d/{{file}}" > "$d/Input.tla"
    java -XX:+UseParallelGC -cp "{{cp}}" tlc2.TLC -workers auto -deadlock -metadir .tla-states -cleanup "$d/$D.tla"
