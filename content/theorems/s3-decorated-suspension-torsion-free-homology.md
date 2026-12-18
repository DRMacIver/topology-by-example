---
name: "An $S_3$-decorated suspension has torsion-free homology iff the space does"
kind: transfer
operator: s3-decorated-suspension
rule: iff-all
property: torsion-free-homology
status: lean
lean: TopologyByExample.DecoratedSuspension.torsionFreeHomologySpace_iff
---
## Statement

The $S_3$-decorated suspension [$S_3$-decorated suspension](../operators/s3-decorated-suspension.md) $S_{S_3}(X)$ has
[torsion-free homology](../properties/torsion-free-homology.md) if and only if $X$ does.

## Proof

Because $S_{S_3}(X)$ is homotopy equivalent to the
[two-pole extension](../operators/two-pole-extension.md) $S(X)$, both spaces have
isomorphic integral singular homology in every degree. By
[preservation](two-pole-extension-torsion-free-homology.md) and
[reflection](two-pole-extension-torsion-free-homology-reflection.md) for $S(X)$,
$S_{S_3}(X)$ has torsion-free homology if and only if $X$ does. $\blacksquare$
