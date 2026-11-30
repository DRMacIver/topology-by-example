---
name: An open subspace of a compact Hausdorff space that is not normal
status: lean
lean: TopologyByExample.DeletedTychonoffPlank.isOpen_and_not_normalSpace
order: 1
---
## Statement

The deleted plank $D$ is an open subspace of the plank $T$, and it is not
[normal](../../../properties/normal.md).

## Proof

*$D$ is open.* The plank is a product of two Hausdorff spaces, so it is Hausdorff and its points
are closed; hence $D$, the complement of the corner, is open in $T$.

*$D$ is not normal.* Let $A = \{\omega_1\} \times \mathbb{N}$ be the right edge and
$B = \omega_1 \times \{\omega\}$ the top edge. They are disjoint subsets of $D$, and closed in $D$:
they are the traces on $D$ of the closed sets $\{\omega_1\} \times [0, \omega]$ and
$[0, \omega_1] \times \{\omega\}$ of $T$, whose only other point is the corner. Let $U \supseteq A$
and $V \supseteq B$ be open in $D$; we show that they meet.

For each natural number $n$ the map $s \mapsto (s, n)$ from $[0, \omega_1]$ to $D$ is continuous,
so $\{s : (s, n) \in U\}$ is an open set containing $\omega_1$. The sets
$\{s : b < s \le \omega_1\}$ with $b < \omega_1$ form a neighbourhood base at $\omega_1$, since
[$[0, \omega_1]$ carries the order topology](../../omega-one-plus-one/results/ordinal-space.md); so
there is a countable ordinal $b_n$ with $(s, n) \in U$ for every countable ordinal $s > b_n$. The
set $\{b_n : n \in \mathbb{N}\}$
[has an upper bound in $\omega_1$](../../omega-one/results/countable-sets-bounded.md), and since
[$\omega_1$ has no greatest element](../../omega-one/results/no-greatest-element.md) there is a
countable ordinal $a$ with $a > b_n$ for every $n$. Then $(a, n) \in U$ for every $n$.

The point $(a, \omega)$ lies in $B \subseteq V$, and the map $k \mapsto (a, k)$ from $[0, \omega]$
to $D$ is continuous, so $\{k : (a, k) \in V\}$ is a neighbourhood of $\omega$ in $[0, \omega]$
and contains some natural number $n$. Then $(a, n) \in U \cap V$. So the disjoint closed sets $A$
and $B$ have no disjoint neighbourhoods, and $D$ is not normal. The same argument is given on the
page of the plank, as the result that
[the deleted plank is not normal](../../tychonoff-plank/results/deleted-plank-not-normal.md).
$\blacksquare$

The plank is compact and Hausdorff, hence normal, since
[compact Hausdorff spaces are normal](../../../theorems/compact-t2-implies-normal.md). So
normality does not pass to open subspaces, even of compact Hausdorff spaces.
