---
value: false
status: lean
lean: TopologyByExample.OmegaOne.not_sigmaDiscreteSpace
---
A *club* is a closed unbounded subset of $\omega_1$. Countably many
clubs have unbounded intersection. Indeed, above any starting bound
choose a strictly increasing sequence visiting each club infinitely
often. Its [countable supremum](results/countable-sets-bounded.md)
belongs to every club by closedness.

Every discrete subset $D$ of $\omega_1$ misses a club. If $D$ is
bounded by $\alpha$, take the tail $(\alpha,\omega_1)$, which is
[closed](results/closed-initial-segments-open.md). Otherwise use
$\overline D\setminus D$. This set is closed because, for $x\in D$,
an open set isolating $x$ in $D$ also isolates it in $\overline D$.
Indeed, deleting $x$ leaves an open set disjoint from $D$. Above
any bound a strictly increasing sequence in $D$ has a supremum in
$\overline D$ which cannot lie in $D$ by discreteness. Thus
$\overline D\setminus D$ is unbounded.

Given countably many discrete sets, intersect the corresponding clubs.
Any point of the intersection lies outside every one of the sets.
$\blacksquare$
