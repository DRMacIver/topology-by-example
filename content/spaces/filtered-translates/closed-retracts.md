---
value: true
status: lean
lean: TopologyByExample.FilteredTranslates.closed_retracts
---
Let $f:X\to X$ be a continuous retraction. First we show that $f$
is continuous for the ordinary topology on both copies of $\mathbb R$.

For nonintegral $t$, the set $t+\mathbb Z$ is closed in $X$.
Its ordinary open complement is invariant under integer translation
and contains all natural numbers. Given $p$, choose $t$ so that
$t+\mathbb Z$ misses both $\mathbb Z$ and $f(p)$. There is then an
ordinary closed interval neighbourhood $I$ of $p$ whose image misses
$t+\mathbb Z$. The sets
$$
I\cap f^{-1}([t+k,t+k+1]),\qquad k\in\mathbb Z,
$$
are ordinarily closed since each target interval is
[closed in $X$](t1.md). They are disjoint and cover $I$. By
[Sierpiński's theorem](../../theorems/sierpinski-theorem.md),
a single interval $[t+k,t+k+1]$ contains $f(I)$. On this interval
the two topologies coincide, since every ordinarily closed subset
is bounded above and therefore closed in $X$. This proves ordinary
continuity at $p$.

The range of $f$ is now an interval, ordinarily closed since it is
the fixed point set of $f$. If bounded above, it is closed in $X$.
Otherwise $f$ fixes a final ray. For nonintegral $x$, the sequence
$x+n$ consists eventually of fixed points and converges to $x$ in $X$,
so it also converges to $f(x)$. The closed set $x+\mathbb Z$ contains
all its terms and therefore contains $f(x)$.

The ordinarily continuous function $x\mapsto f(x)-x$ takes integer
values on the dense set of nonintegers, hence everywhere.
Connectedness makes it constant, and it vanishes on the fixed ray.
Thus $f$ is the identity in this case. $\blacksquare$
