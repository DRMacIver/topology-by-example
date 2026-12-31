---
name: 'The first alpha property when the tower number exceeds $\aleph_1$'
order: 4
status: lean
lean: TopologyByExample.Alpha.PolarGap.large
---
## Statement

If the [tower number](../../../axioms/tower-number-aleph-one.md)
satisfies $\mathfrak t>\aleph_1$, every
[polar space of a two-sided gap](../index.md) has
[$\alpha_1$](../../../properties/alpha-1.md).

## Proof

No infinite set converges to an isolated point. For a sequence of
countably infinite sets converging to one of the two extra points,
discard $p,q$ from each set and call the remaining sets $S_n$.
This removes only finitely many points from each set.

*At $p$.* Each $S_n$ [belongs to $I$](polars.md).
For every $\alpha<\omega_1$ choose $f_\alpha(n)\in\mathbb N$
strictly above every element of $S_n\cap A_\alpha$.
Since [$\mathfrak t\le\mathfrak b$](../../../theorems/tower-number-le-bounding-number.md),
the [bounding number](../../../axioms/bounding-number-aleph-one.md) exceeds
$\aleph_1$. Take $g$ eventually dominating every $f_\alpha$.
The set
$$
S=\bigcup_n\{m\in S_n:m\ge g(n)\}
$$
almost contains each $S_n$. For fixed $\alpha$, only finitely many
terms in this union meet $A_\alpha$, each in finitely many points.
Hence $S\in I$ and $S$ converges to $p$.

*At $q$.* Each $S_n$ [belongs to $J$](polars.md). In fact each
$D\in J$ is almost contained in some $A_\alpha$. Otherwise the
$D\setminus A_\alpha$ are infinite and decreasing modulo finite
sets, so all their finite intersections are infinite.
By the [relation between the pseudo-intersection and tower numbers](../../../theorems/pseudo-intersection-and-tower-at-aleph-one.md),
$\mathfrak p>\aleph_1$. There is an infinite
[pseudo-intersection](../../../axioms/pseudo-intersection-number-continuum.md),
which we can intersect with $D$. It belongs to $I$ and is an
infinite subset of $D$, contradicting $D\in J$.

Choose $\alpha_n$ with $S_n\subseteq^* A_{\alpha_n}$. Take a
[countable ordinal bound](../../../spaces/omega-one/results/countable-sets-bounded.md)
$\beta$ of all $\alpha_n$. The set $(\bigcup_n S_n)\cap A_\beta$
belongs to $J$ and almost contains every $S_n$. Thus it gives the
required converging set at $q$. $\blacksquare$
