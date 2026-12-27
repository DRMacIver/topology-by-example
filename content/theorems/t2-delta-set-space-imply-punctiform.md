---
name: "Hausdorff $\\Delta$-spaces are punctiform"
kind: implication
hypotheses: [t2, delta-set-space]
conclusion: punctiform
status: lean
lean: TopologyByExample.DeltaSetSpace.punctiform
---
## Statement

Every [Hausdorff](../properties/t2.md) [$\Delta$-space](../properties/delta-set-space.md) is
[punctiform](../properties/punctiform.md).

## Proof

A compact connected subset is [scattered](t2-delta-set-space-compact-subsets.md).
If nonempty it has an isolated point, which is also closed and
therefore forms the whole subset by connectedness. $\blacksquare$
