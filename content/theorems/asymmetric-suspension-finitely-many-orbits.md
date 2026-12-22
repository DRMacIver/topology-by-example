---
name: "An asymmetric suspension has finitely many homeomorphism orbits iff the space does"
kind: transfer
operator: asymmetric-suspension
rule: iff-all
property: finitely-many-orbits
status: lean
lean: TopologyByExample.DecoratedSuspension.finitelyManyOrbitsSpace_iff
---
## Statement

The asymmetric suspension [asymmetric suspension](../operators/asymmetric-suspension.md) $S_{\mathrm{asym}}(X)$ has
[finitely many homeomorphism orbits](../properties/finitely-many-orbits.md) if and only
if $X$ does.

## Proof

Every self-homeomorphism of $S_{\mathrm{asym}}(X)$ preserves $X$ and restricts to a self-homeomorphism
of $X$, and every self-homeomorphism of $X$ extends to $S_{\mathrm{asym}}(X)$ by acting as the identity
on the adjoined points. Thus the orbits inside $X$ are exactly the orbits of $X$, and the
adjoined three-point poset $\{p\} \sqcup \{q_0 < q_1\}$ contributes only finitely many additional orbits. $\blacksquare$
