---
name: 'An $F_\sigma$ description of convergence'
order: 3
status: lean
lean: TopologyByExample.Alpha.TransversalStars.codes_eq_iUnion_closed
---
## Statement

Let $f:\mathbb N\to T$ be any sequence. Identify each subset of
$\mathbb N$ with its characteristic function in the product
$2^{\mathbb N}$ of discrete two-point spaces. The family
$$
\{I\subseteq\mathbb N:f[I]\text{ converges to the root}\}
$$
is an [$F_\sigma$ set](../../../glossary/g-delta-and-f-sigma-sets.md).

## Proof

Let $\mathcal G\subseteq 2^T$ consist of the sets of words lying in a
single star or branch, allowing the root in either case. A set lies
in one star with the root precisely when its nonempty words have the
same parent. A set lies in one branch with the root precisely when
its words are pairwise comparable. Indeed, comparable words extend
consistently to an infinite sequence, continuing arbitrarily if their
lengths are bounded.

Both conditions are closed since a violation of either is witnessed
by two words. Thus $\mathcal G$ is closed and is compact by
[Tychonoff's theorem](../../../theorems/tychonoff.md).

For a fixed $m\in\mathbb N$ consider the tuples
$(I,G_1,\dots,G_m)\in 2^{\mathbb N}\times\mathcal G^m$ satisfying
$$
i\in I\ \Longrightarrow\ f(i)\in\bigcup_{j=1}^m G_j
\qquad(i\in\mathbb N).
$$
Failure at any one $i$ is an open condition on finitely many coordinates.
The tuples therefore form a compact set. Its projection onto
$2^{\mathbb N}$ is compact and hence closed. By the
[convergence criterion](convergence.md), the union of these projections
over all $m$ gives precisely the stated family. $\blacksquare$
