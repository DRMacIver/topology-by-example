---
name: Countable tightness descends from a level refinement
kind: general
concerns:
  properties: [countable-tightness]
status: lean
lean: TopologyByExample.LevelRefinement.countablyTight
---
## Statement

Let $Y$ be a space and $X_h$ the [level refinement](level-ideal-closure.md)
for $h:Y\to\mathbb N$. If $X_h$ has
[countable tightness](../properties/countable-tightness.md), then $Y$
has countable tightness.

## Proof

Take $p$ in the closure of $A$ in $Y$. If $p$ belongs to the closure
of $A$ in $X_h$, choose a countable subset of $A$ with $p$ in its
closure there. The same subset works in $Y$ by continuity of the
identity $X_h\to Y$.

Otherwise the [closure formula](level-ideal-closure.md) gives an open
neighbourhood $U$ of $p$ in $Y$ with $U\cap A$ small. This set is
countable because it meets each level in only finitely many points.
It meets every neighbourhood of $p$ in $Y$, as required. $\blacksquare$
