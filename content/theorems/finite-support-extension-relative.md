---
name: Relative homotopy in finite support extensions
kind: general
concerns:
  properties: [totally-separated, contractible]
  operators: [finite-support-extension]
status: lean
lean: TopologyByExample.FiniteSupportExtension.homotopicRel_iff
---
## Statement

Suppose $X$ is [totally separated](../properties/totally-separated.md).
Two maps to the [finite support extension](../operators/finite-support-extension.md)
$F(X)$ are homotopic relative to a prescribed set if and only if they
are homotopic and agree on that set.

## Proof

Necessity follows from the definition. For sufficiency use the
[homotopy through a common specialisation](finite-support-extension-homotopy.md).
It leaves every coincidence fixed. $\blacksquare$
