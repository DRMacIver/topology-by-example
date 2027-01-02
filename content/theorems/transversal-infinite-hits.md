---
name: 'Covering all but finitely many points by a finite union'
kind: general
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.finite_cover_of_infinite_hits
---
## Statement

Let $B\subseteq D$ and let $\mathcal L$ be a countable family of
subsets of $D$. Suppose every infinite subset of $B$ meets some
member of $\mathcal L$ in an infinite set.

Then some finite subfamily $\mathcal F\subseteq\mathcal L$ satisfies
$$
 B\setminus\bigcup\mathcal F\ \text{is finite}.
$$

## Proof

Choose increasing finite subfamilies $\mathcal F_n$ with union
$\mathcal L$, for example by numbering the members with distinct
natural numbers and using those numbered at most $n$.

If each $B\setminus\bigcup\mathcal F_n$ is infinite, choose
$x_n$ in it distinct from all points chosen earlier. The set
$\{x_n\mid n\in\mathbb N\}$ is an infinite subset of $B$. Each
$L\in\mathcal L$ belongs to some $\mathcal F_m$, so $x_n\notin L$
for every $n\ge m$. This contradicts the hypothesis. $\blacksquare$
