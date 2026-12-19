---
name: Closed points in $T_D$ monotone convergence spaces with finitely many orbits
kind: implication
hypotheses: [t-d, d-space, finitely-many-orbits]
conditions: [nonempty]
conclusion: has-closed-point
status: lean
lean: TopologyByExample.LocallyClosedOrbits.hasClosedPoint
---
## Statement

Every nonempty [$T_D$](../properties/t-d.md) [$d$-space](../properties/d-space.md)
with [finitely many orbits](../properties/finitely-many-orbits.md)
has a [closed point](../properties/has-closed-point.md).

## Proof

In fact each $x$ has a closed specialisation. Choose a
[minimal point](locally-closed-orbit-minima.md) $y$ of
$\overline{\{x\}}$. Since $\overline{\{y\}}\subseteq\overline{\{x\}}$,
minimality gives $\overline{\{y\}}=\{y\}$. $\blacksquare$
