---
name: Shared extensions are locally path connected
kind: transfer
operator: shared-extension
clauses:
  - [result.locally-path-connected]
status: lean
lean: instance
---
## Statement

Every [shared extension](../operators/shared-extension.md) is locally path connected.

## Proof

At an original point the basic neighbourhoods $E(U)$ are
[path connected](shared-extension-paths.md). At each added point take
the open singleton. $\blacksquare$
