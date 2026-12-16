# tmpl-rego-opa-opa

KubeRocketCI template for a bundle of [Open Policy Agent](https://www.openpolicyagent.org) (OPA) policies written in Rego v1.

## Layout

```
.manifest                         bundle metadata (revision and roots)
global/policies.rego              matchers: which policy applies to which file
global/policies_tests.rego        tests for the matchers
global/<area>/<policy>.rego       policy rules (deny)
global/<area>/<policy>.meta.rego  violation metadata: type, severity, description
global/<area>/<policy>_tests.rego tests for the policy
```

The example policies check Maven `pom.xml` files, Spring `application.yml` files and Kubernetes deploy templates (containers running as root).

## Stack

| Component | Version                                                                      |
| --------- | ---------------------------------------------------------------------------- |
| OPA       | 1.23 in CI. The `import rego.v1` lines keep the policies valid on OPA 0.59+. |
| Rego      | v1 syntax (`if`, `contains`)                                                 |

## Develop

```bash
opa fmt --fail .                                  # formatting
opa check --strict --bundle ./                    # static checks
opa test --bundle ./ --verbose --format pretty    # unit tests
```

To add a policy, create `<name>.rego`, `<name>.meta.rego` and `<name>_tests.rego` in a new folder under `global/`, then add a `match` rule for it in `global/policies.rego`.

## License

Apache License 2.0, see [LICENSE](LICENSE).
