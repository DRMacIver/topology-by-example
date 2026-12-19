---
name: Closed specialisations from a countable dispersion set
kind: general
concerns:
  properties: [countably-metacompact, t0, has-countable-dispersion-set, has-closed-point]
status: lean
lean: TopologyByExample.CompactCurveTests.ofCountable
---
## Statement

In a [countably metacompact](../properties/countably-metacompact.md)
[$T_0$](../properties/t0.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md),
each point specialises to a closed point.

## Proof

Let $D$ be a countable dispersion set and suppose
$K=\overline{\{x\}}$ contains no closed point. For each $y\in K$,
the closure of $\{y\}$ lies in $K$ and meets $D$. Otherwise this
connected closure would be a singleton.

Every open cover of $K$ has a countable subcover. Simply choose a member
at each point of $K\cap D$. These members cover all of $K$, since each
$y\in K$ specialises to a point of $K\cap D$. But countable
metacompactness makes
[point closures countably compact](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md),
so $K$ is compact. A nonempty compact $T_0$ space contains a closed
point, which is closed in the whole space since $K$ is closed.
This contradicts our assumption. $\blacksquare$
