# luau_module_tests

<p align="center"><img src=".github/readme/card.png" width="100%" alt="Luau module tests for Blazium Engine"></p>

**Luau:** Luau as a scripting language next to GDScript, with an editor, formatter, debugger hooks and a language server.

Main classes: `LuauScript`, `LuaState`, `LuauFormatter`, `LuauLanguageProtocol`.

## Watch it run

<a href="https://github.com/blazium-games/blazium-assets/blob/main/Marketing/Videos/modules/module-luau-walkthrough.mp4"><img src=".github/readme/results.png" width="100%" alt="The Luau tests running on Blazium 0.9.83"></a>

Recorded on 2026-12-19 with the released Blazium 0.9.83 editor for Windows (Godot 4.8 line): **46 tests, 131 checks, none failing.** [Watch the walkthrough](https://github.com/blazium-games/blazium-assets/blob/main/Marketing/Videos/modules/module-luau-walkthrough.mp4) (30 s). It shows the test files, the code of one test and the real run, with nothing typed by hand.

Run the same tests yourself from this folder. The [Blazium CLI](https://blazium.app/download/cli) downloads the exact editor version and gives you its path, so you test on the same build as the recording:

```bash
blazium-cli install 0.9.83
"$(blazium-cli editors path 0.9.83)" --headless --path . -s run_tests.gd
```

In PowerShell:

```powershell
blazium-cli install 0.9.83
& (blazium-cli editors path 0.9.83) --headless --path . -s run_tests.gd
```

To try another build, install it by version number (`blazium-cli install <version>`) and pass that number to `editors path`. `blazium-cli editors` lists what you have installed.

Autowork integration tests for the Blazium Engine **Luau** built-in module.

## Requirements

Build Blazium with:

```powershell
python -m SCons platform=windows target=editor module_luau_module_enabled=yes module_autowork_enabled=yes tests=yes
```

Use a build from a branch that includes `modules/luau_module`.

## Run locally

```powershell
blazium --headless --path . -s run_tests.gd
```

Filter a single test:

```powershell
blazium --headless --path . --aw-test=test_007_require
```

CI exports JUnit to `results/junit.xml` on failure.

## Fixtures

| Path | Purpose |
|------|---------|
| `fixtures/scripts/table_dsl/` | Table DSL scripts |
| `fixtures/scripts/gdclass/` | Annotation + `gdclass()` syntax |
| `fixtures/scripts/require/` | `require()` modules |

Exit code equals the Autowork fail count (`0` = pass).
