---
name: A two-pole extension has finitely many homeomorphism orbits iff the space does
kind: transfer
operator: two-pole-extension
rule: iff-all
property: finitely-many-orbits
status: lean
lean: TopologyByExample.TwoPoleExtension.finitelyManyOrbitsSpace_iff
---
## Statement

The [two-pole extension](../operators/two-pole-extension.md) $S(X)$ has
[finitely many homeomorphism orbits](../properties/finitely-many-orbits.md)
if and only if $X$ does.

## Proof

The two poles are the only closed points of $S(X)$ and are exchanged by the
self-homeomorphism fixing $X$ pointwise and swapping the poles, so they form a single
homeomorphism orbit. Every self-homeomorphism of $S(X)$ preserves $X$ and induces a
self-homeomorphism of $X$, and every self-homeomorphism of $X$ extends to $S(X)$ by
fixing both poles. Hence the remaining orbits of $S(X)$ are precisely the orbits of $X$,
so $S(X)$ has finitely many orbits if and only if $X$ does. $\blacksquare$
