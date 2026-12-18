---
name: "An $S_3$-decorated suspension has finitely many homeomorphism orbits iff the space does"
kind: transfer
operator: s3-decorated-suspension
rule: iff-all
property: finitely-many-orbits
status: lean
lean: TopologyByExample.DecoratedSuspension.finitelyManyOrbitsSpace_iff
---
## Statement

The $S_3$-decorated suspension [$S_3$-decorated suspension](../operators/s3-decorated-suspension.md) $S_{S_3}(X)$ has
[finitely many homeomorphism orbits](../properties/finitely-many-orbits.md) if and only
if $X$ does.

## Proof

Every self-homeomorphism of $S_{S_3}(X)$ preserves $X$ and restricts to a self-homeomorphism
of $X$, and every self-homeomorphism of $X$ extends to $S_{S_3}(X)$ by acting as the identity
on the adjoined points. Thus the orbits inside $X$ are exactly the orbits of $X$, and the
adjoined five-point poset $\{p\} \sqcup V_3$ contributes only finitely many additional orbits. $\blacksquare$
