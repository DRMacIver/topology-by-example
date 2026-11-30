---
name: The deleted plank is an open subspace that is not normal
status: lean
lean: TopologyByExample.TychonoffPlank.isOpen_deleted_and_not_normalSpace
order: 1
references:
  - {source: steen-seebach-2e, locator: "Example 87", note: "the deleted Tychonoff plank"}
  - {source: engelking, locator: "Problem 3.12.20(a), p. 237"}
---
## Statement

The deleted plank $D = T \setminus \{(\omega_1, \omega)\}$ is open in $T$, and it is not
[normal](../../../properties/normal.md).

## Proof

The plank is a product of two Hausdorff spaces, so it is Hausdorff and its points are
closed; hence $D$, the complement of a point, is open.

Let $A = \{\omega_1\} \times \mathbb{N}$ be the right edge and
$B = \omega_1 \times \{\omega\}$ the top edge. They are disjoint, and both lie in $D$.
They are closed in $D$: $A$ is the trace on $D$ of the closed set
$\{\omega_1\} \times [0, \omega]$, and $B$ is the trace on $D$ of the closed set
$[0, \omega_1] \times \{\omega\}$, because the only point of either closed set missing
from the corresponding edge is the corner.

Suppose that $U$ and $V$ are open subsets of $D$ with $A \subseteq U$ and
$B \subseteq V$. We show that $U$ and $V$ meet.

Fix $n \in \mathbb{N}$. The map $s \mapsto (s, n)$ from $[0, \omega_1]$ to $D$ is
continuous, so $\{s : (s, n) \in U\}$ is open in $[0, \omega_1]$, and it contains
$\omega_1$, since $(\omega_1, n) \in A$. The sets $\{s : b < s \le \omega_1\}$ with
$b < \omega_1$ form a neighbourhood base at $\omega_1$, since
[$[0, \omega_1]$ carries the order topology](../../omega-one-plus-one/results/ordinal-space.md).
So there is a countable ordinal $b_n$ with $(s, n) \in U$ for every countable ordinal
$s > b_n$.

The set $\{b_n : n \in \mathbb{N}\}$ is countable, so
[it has an upper bound in $\omega_1$](../../omega-one/results/countable-sets-bounded.md),
and since [$\omega_1$ has no greatest element](../../omega-one/results/no-greatest-element.md)
there is a countable ordinal $a$ with $a > b_n$ for every $n$. Then $(a, n) \in U$ for
every $n \in \mathbb{N}$.

The point $(a, \omega)$ lies in $B \subseteq V$. The map $k \mapsto (a, k)$ from
$[0, \omega]$ to $D$ is continuous, so $\{k : (a, k) \in V\}$ is an open subset of
$[0, \omega]$ containing $\omega$. It therefore contains some natural number $n$. Then
$(a, n) \in U \cap V$.

So the disjoint closed sets $A$ and $B$ have no disjoint neighbourhoods in $D$, and $D$
is not normal. $\blacksquare$

The plank itself is compact and Hausdorff, hence normal. So an open subspace of a
compact Hausdorff space need not be normal. The
[deleted Tychonoff plank](../../deleted-tychonoff-plank/index.md) has a page of its own.
