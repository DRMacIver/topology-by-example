---
name: Finitely many orbits of a torsion homeomorphism group give a $d$-space under T₀
kind: implication
hypotheses: [t0, torsion-homeomorphism-group, finitely-many-orbits]
conclusion: d-space
status: lean
lean: TopologyByExample.dSpace_of_t0_torsion_finitelyManyOrbits
---
## Statement

A [T₀](../properties/t0.md) space with a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md)
is a [$d$-space](../properties/d-space.md).

## Proof

Order the points by $x\le y$ if $x\in\overline{\{y\}}$. Each homeomorphism
$h$ preserves this order. If $x<h(x)$, iterating $h$ gives a strictly
increasing chain returning to $x$, since $h$ has finite order. Thus each
orbit is an antichain. A strict chain can have at most one point per orbit.

Every nonempty directed set $D$ therefore has a maximal element $m$.
For any $x\in D$, a common upper bound of $m$ and $x$ in $D$ must equal
$m$. Hence $m$ is the greatest element of $D$, so it is its supremum
and lies in $\overline D$. $\blacksquare$
