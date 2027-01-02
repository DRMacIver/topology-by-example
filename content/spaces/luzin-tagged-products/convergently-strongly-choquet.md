---
value: false
status: lean
lean: TopologyByExample.QuasiTwins.not_convergentlyStronglyChoquet
lean_proof: TopologyByExample.QuasiTwins.not_convergentlyStronglyChoquet (TopologyByExample.QuasiTwins.sites_uncountable required_pos_exists_2d_luzin_2d_set)
---
The level $K=\{x:t_x=0\}$ is
[compact](results/compact-levels.md) and is the intersection of the
open sets $\{x:t_x<1/(n+1)\}$ for $n\in\mathbb N$. A convergent
strategy would [restrict to $K$](../../theorems/convergent-choquet-subspaces.md).
There would then be one countable family of open sets in $K$ supplying
[neighbourhood bases at all its closed points](../../theorems/convergent-choquet-bases-at-closed-points.md).

Each $a\in A$ gives two points $a^0,a^1$ of $K$, with letter sets
$\{a_i\}$ and a single tag $(a,0)$ or $(a,1)$. Both are closed points
of $K$. Indeed, by the [order description](results/order.md), a
predecessor in $K$ would have to keep the letters and the tag. It
cannot add a tag of the other colour.

For an open $V\subseteq K$, let $S_V$ be the set of $a\in A$ with
$a^1\in V$ and $a^0\notin V$. For each $a\in S_V$, choose a basic
neighbourhood of $a^1$ in $V$, fixing an initial word of $a$ and
excluding finitely many tags. If $b\in S_V$ begins with this same
word, the tag $(b,0)$ must be among those excluded, since otherwise
$b^0$ would belong to $V$. Thus each $a\in S_V$ has an initial word
shared by only finitely many labels in $S_V$. There are countably
many initial words, so $S_V$ is countable. Exchanging the two
colours gives the same conclusion for the opposite separation.

Excluding $(a,0)$ gives a neighbourhood of $a^1$ missing $a^0$.
Hence the countable family of bases would have sets $S_V$ covering
the uncountable set $A$, a contradiction. $\blacksquare$
