---
name: A small basis for the finite support extension of a discrete space
kind: transfer
operator: finite-support-extension
clauses:
  - [~arg1.discrete, ~arg1.cardinality-at-most-c, result.weight-at-most-c]
status: lean
lean: TopologyByExample.FiniteSupportExtension.weight_bound
lean_proof: "fun _ h ↦ TopologyByExample.FiniteSupportExtension.weight_bound h"
---
## Statement

If $X$ is [discrete](../properties/discrete.md) and has
[cardinality at most continuum](../properties/cardinality-at-most-c.md),
its [finite support extension](../operators/finite-support-extension.md)
has [weight at most continuum](../properties/weight-at-most-c.md).

## Proof

An original point has its singleton as a least open neighbourhood.
The least open neighbourhood of a vertex $v_F$ consists of all points
whose support lies in $F$. Its trace on $X$ is open by discreteness.
These neighbourhoods form a basis indexed by the points of the
extension, which [number at most continuum](finite-support-extension-cardinality-at-most-c.md).
$\blacksquare$
