---
name: 'First countability from countable fan tightness in strategically Rothberger, weakly first countable, weakly σ-discrete $T_{1/2}$ spaces'
kind: implication
hypotheses: [weakly-first-countable, weakly-sigma-discrete, countable-fan-tightness, t-half, strategically-rothberger]
conclusion: first-countable
status: lean
lean: TopologyByExample.RadialMore.Weak.first_half_of_history
lean_proof: >-
  @TopologyByExample.RadialMore.Weak.first_half_of_history X t h1 h2 h3 h4 h5
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
[weakly σ-discrete](../properties/weakly-sigma-discrete.md) and
[$T_{1/2}$](../properties/t-half.md). If it has
[countable fan tightness](../properties/countable-fan-tightness.md)
and is [strategically Rothberger](../properties/strategically-rothberger.md),
then it is [first countable](../properties/first-countable.md).

## Proof

The subspace $Y$ of nonisolated points is closed and $T_1$.
Weak σ-discreteness passes to $Y$ by
[restriction](continuous-injections-weakly-sigma-discrete.md).
We show $Y$ is countable by
[induction on its discrete layers](weakly-sigma-discrete-countable-traces.md).

Let $S$ be closed in $Y$ with only countably many points nonisolated
in $S$. It is closed in $X$. A weak base restricts to $S$, since
one tests openness in $S$ by adjoining $X\setminus S$. To see that
fan tightness restricts as well, take the same finite selections
in $X$ and use the subspace closure formula. Thus $S$ is
[first countable](weak-base-near-nonisolated-points.md)
and has [$G_\delta$ points](first-countable-t1-implies-gdelta-points.md).

The Rothberger strategy restricts to $S$. Lift each member of a cover
of $S$ to an open set of $X$ and adjoin $X\setminus S$ to each lift.
Apply the strategy and restrict its choice back to $S$.
[Galvin’s theorem](strategically-rothberger-gdelta-points-implies-countable.md)
now makes $S$ countable. This completes the induction.

With $Y$ countable, apply the [same fan tightness argument](weak-base-near-nonisolated-points.md)
in $X$. $\blacksquare$
