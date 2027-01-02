---
name: 'Simultaneous infinite intersections for overlapping rows'
kind: general
concerns:
  properties: [full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.HasFull.simultaneous_unrestricted
---
## Statement

Fix a point $x$ of a space $X$. Let $(S_i)_{i\in\mathbb N}$ be a
[converging array](alpha-triple-tails.md) at $x$. Its rows may
overlap or repeat. Suppose that for every choice of infinite
$T_i\subseteq S_i$ there is a set converging to $x$ that meets
every $T_i$.

Let $(E_j)_{j\in\mathbb N}$ be subsets of $X$ such that for each
$j$ there are infinitely many $i$ with $S_i\cap E_j$ infinite.
Then some $A\subseteq\bigcup_i S_i$ converges to $x$ and meets
each $E_j$ in an infinite set.

## Proof

When the rows overlap, one point might account for all the
intersections with a given $E_j$. We first assign rows to the
$E_j$ and then make the assigned parts disjoint.

Enumerate the pairs $(j,k)\in\mathbb N^2$. At each pair choose
a fresh index $i(j,k)$ with $S_{i(j,k)}\cap E_j$ infinite.
Only finitely many indices have been used so far. Thin these
intersections to pairwise disjoint infinite sets
$$
 V_{j,k}\subseteq S_{i(j,k)}\cap E_j.
$$
Indeed, visit each pair infinitely often, choosing a point unused
at any earlier visit. All the $V_{j,k}$ converge to $x$ as subsets
of the original rows.

The hypothesis on thinnings persists on these new rows. Given a
thinning, put each thinned set at its assigned index and leave
unused rows unchanged. This works because the assignments are
injective, as in the [finite block lemma](transversal-full-blocks.md).
A set converging to $x$ and meeting every row of this extension
meets every row of the thinning.

For fixed $j$ the set $E_j$ contains all the infinite rows $V_{j,k}$
as $k$ varies. Thus [simultaneous selection for disjoint rows](transversal-simultaneous.md)
applies to $(V_{j,k})$ and $(E_j)$. The resulting set lies in
$\bigcup_{j,k}V_{j,k}\subseteq\bigcup_i S_i$ and has the required
intersections. $\blacksquare$
