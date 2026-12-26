---
name: Functional countability in shared extensions
kind: transfer
operator: shared-extension
clauses:
  - [result.functionally-countable]
status: lean
lean: TopologyByExample.SharedExtension.functionallyCountable
---
## Statement

Every [shared extension](../operators/shared-extension.md) is [functionally countable](../properties/functionally-countable.md).

## Proof

If the original space is nonempty then its shared extension is
[strongly connected](shared-extension-strongly-connected.md), hence
[functionally countable](strongly-connected-implies-functionally-countable.md).
Otherwise only the countably many shared points remain. $\blacksquare$
