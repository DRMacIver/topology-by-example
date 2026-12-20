---
name: Fixed points from a generic point and finitely many orbits in a $T_D$ $d$-space
kind: implication
hypotheses: [t-d, d-space, finitely-many-orbits, has-generic-point]
conclusion: fixed-point-property
status: lean
lean: TopologyByExample.LocallyClosedOrbits.fixedPointProperty
---
## Statement

Every [$T_D$](../properties/t-d.md) [$d$-space](../properties/d-space.md)
with [finitely many orbits](../properties/finitely-many-orbits.md)
and a [generic point](../properties/has-generic-point.md)
has the [fixed point property](../properties/fixed-point-property.md).

## Proof

For a continuous self-map $f$, let $S$ consist of all points $x$
such that $f(x)\le x$ in the specialisation order. The generic point
belongs to $S$. Choose a [minimal element](locally-closed-orbit-minima.md)
$x$ of $S$. Since $f$ preserves the order, $f(f(x))\le f(x)$.
Thus $f(x)\in S$, so $f(x)=x$. $\blacksquare$
