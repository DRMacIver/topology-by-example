---
name: "Hausdorff spaces of finite cellularity"
kind: implication
hypotheses: [countably-many-regular-open-sets, t2]
conclusion: finite
status: lean
lean: TopologyByExample.CountablyManyRegularOpenSets.finite_of_t2
---
## Statement

A [Hausdorff](../properties/t2.md) space with
[countably many regular open sets](../properties/countably-many-regular-open-sets.md)
is [finite](../properties/finite.md).

## Proof

There are [finitely many irreducible components](finite-regular-open-algebra.md).
Each component is a singleton, since two distinct points would have
disjoint open neighbourhoods. These components cover the space. $\blacksquare$
