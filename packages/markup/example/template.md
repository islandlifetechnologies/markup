<!-- markup:template {"template": "The answer to life is: ${20 * 2 + 2}"} /-->
<!-- markup:output -->
The answer to life is: 42
<!-- /markup:output -->

<!-- markup:template
context:
  pubspec: ${yaon.decode(File('pubspec.yaml').readAsStringSync())}
template: |
  ```yaml
  dependencies:
    ${pubspec.name}: ^${pubspec.version}
  ```
/-->
<!-- markup:output -->
```yaml
dependencies:
  markup: ^1.1.0
```
<!-- /markup:output -->
