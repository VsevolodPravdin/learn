#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: run-active.sh <file>"
  exit 2
fi

file="$1"

# Resolve to absolute path
if [[ "$file" != /* ]]; then
  file="$PWD/$file"
fi

root="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
run_dir="$root/.run"
mkdir -p "$run_dir"

base_name="$(basename "$file")"
name="${base_name%.*}"
ext="${base_name##*.}"
ext_lc="$(echo "$ext" | tr '[:upper:]' '[:lower:]')"

echo "=== Running: $file"
echo "=== Workspace: $root"

case "$ext_lc" in
  c)
    out="$run_dir/c"
    mkdir -p "$out"
    gcc "$file" -O2 -Wall -Wextra -o "$out/$name"
    "$out/$name"
    ;;
  cpp|cc|cxx)
    out="$run_dir/cpp"
    mkdir -p "$out"
    g++ "$file" -O2 -Wall -Wextra -o "$out/$name"
    "$out/$name"
    ;;
  py)
    python3 "$file"
    ;;
  js)
    node "$file"
    ;;
  go)
    # For single-file programs this works directly.
    go run "$file"
    ;;
  pas|pp|p)
    out="$run_dir/pascal"
    mkdir -p "$out"
    # -FE sets the output directory for the executable
    # Program name defaults to file base name
    fpc "$file" -FE"$out" >/dev/null
    "$out/$name"
    ;;
  java)
    out="$run_dir/java"
    mkdir -p "$out"
    # Assumes "public class <FileName>" and no package statement.
    javac -d "$out" "$file"
    java -cp "$out" "$name"
    ;;
  cs)
    # Runs single-file console programs by copying into a pre-created console project.
    out="$run_dir/csharp"
    proj="$out/Runner"
    if [[ ! -f "$proj/Runner.csproj" ]]; then
      mkdir -p "$out"
      dotnet new console -o "$proj" -n Runner --framework net8.0 >/dev/null
    fi
    cp "$file" "$proj/Program.cs"
    dotnet run --project "$proj/Runner.csproj"
    ;;
  *)
    echo "Unsupported extension: .$ext_lc"
    echo "Supported: .c .cpp/.cc/.cxx .py .js .go .pas/.pp/.p .java .cs"
    exit 3
    ;;
esac
