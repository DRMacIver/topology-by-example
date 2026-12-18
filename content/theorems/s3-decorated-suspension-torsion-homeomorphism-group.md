---
name: "An $S_3$-decorated suspension has a torsion homeomorphism group iff the space does"
kind: transfer
operator: s3-decorated-suspension
rule: iff-all
property: torsion-homeomorphism-group
status: lean
lean: TopologyByExample.DecoratedSuspension.torsionHomeomorphismGroup_iff
---
## Statement

The $S_3$-decorated suspension [$S_3$-decorated suspension](../operators/s3-decorated-suspension.md) $S_{S_3}(X)$ has a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md) if and only
if $X$ does.

## Proof

Restriction to $X$ and the finite adjoined poset yields $\operatorname{Homeo}(S_{S_3}(X)) \cong \operatorname{Homeo}(X) \times S_3$. Because the second
factor is finite, every element of the product has finite order if and only if every
element of $\operatorname{Homeo}(X)$ has finite order. $\blacksquare$
