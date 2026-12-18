---
name: "An $S_3$-decorated suspension has finitely generated total homology iff the space does"
kind: transfer
operator: s3-decorated-suspension
rule: iff-all
property: finitely-generated-homology
status: lean
lean: TopologyByExample.DecoratedSuspension.finitelyGeneratedHomologySpace_iff
---
## Statement

The $S_3$-decorated suspension [$S_3$-decorated suspension](../operators/s3-decorated-suspension.md) $S_{S_3}(X)$ has
[finitely generated total homology](../properties/finitely-generated-homology.md) if and
only if $X$ does.

## Proof

Because $S_{S_3}(X)$ is homotopy equivalent to the
[two-pole extension](../operators/two-pole-extension.md) $S(X)$, both spaces have
isomorphic integral singular homology in every degree. Thus $S_{S_3}(X)$ has finitely
generated total homology if and only if $S(X)$ does, which holds if and only if $X$
[does](two-pole-extension-finitely-generated-homology.md). $\blacksquare$
