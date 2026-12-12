---
name: A countable power is well-filtered iff its base is
kind: transfer
operator: countable-power
rule: iff-all
property: well-filtered
status: lean
lean: TopologyByExample.wellFilteredSpace_countablePower_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$
is [well-filtered](../properties/well-filtered.md) if and only if $X$ is.

## Proof

Suppose $X$ is well-filtered. The [product argument](product-well-filtered.md)
works with one projection for each $n\in\mathbb N$. Given a closed set
meeting every member of a filtered family of compact saturated sets,
choose a minimal such closed subset $A$ as in that proof. For each $n$
the projected closure $\overline{\pi_n(A)}$ is the closure of a point
$x_n$. Every basic neighbourhood of $x=(x_n)_n$ imposes only finitely
many open coordinate conditions. Each condition separately meets $A$,
so irreducibility gives a point of $A$ satisfying them all. Thus $x\in A$,
and $A\subseteq\overline{\{x\}}$ by the coordinate closure equalities.
Every member of the family therefore contains $x$.

Conversely, let $s$ send each point to the corresponding constant
sequence and let $r$ be projection onto the first coordinate. Both
are continuous and $rs$ is the identity. For a filtered family of
compact saturated sets $K$ in $X$, the saturations of $s(K)$ form a
filtered family of compact saturated sets in the power. Each lies in
$r^{-1}(K)$ since the latter is saturated and contains $s(K)$.
If $\bigcap K\subseteq U$ for an open $U$, the lifted intersection
lies in $r^{-1}(U)$. Well-filteredness of the power puts some lifted
member in $r^{-1}(U)$, giving $K\subseteq U$. $\blacksquare$
