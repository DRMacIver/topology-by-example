---
name: Every neighbourhood contains all sufficiently low points
order: 14
status: lean
lean: TopologyByExample.LiftHull.exists_cutoff
---
## Statement

For each neighbourhood $U$ of any point there exists $b>0$ such
that $\{x:h(x)<b\}\subseteq U$.

## Proof

Every level is nonnegative since the heights are positive. A
first-kind generator has positive level since this bounds its
heights above. A second-kind generator has positive level by the
existence of a lower-level witness.

Each generator $A$ therefore has heights bounded away from zero.
Only finitely many points have height at most $t_A/2$ and those
heights are positive. Its [descendants](height.md) lie above $t_A$.
In a basic neighbourhood there are only finitely many excluded hulls
and individual points. Take $b>0$ below its height cutoff and below
all their lower bounds. $\blacksquare$
