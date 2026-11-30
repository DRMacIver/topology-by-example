---
name: The one-point compactification of a conditionally complete linear order with a least element is the order with a greatest element added
kind: general
status: lean
lean: TopologyByExample.exists_onePoint_homeomorph_withTop_of_conditionallyCompleteLinearOrderBot
concerns:
  properties: [linearly-orderable]
  operators: [one-point-compactification]
---
## Statement

Let $W$ be a linearly ordered set with a least element, in which every nonempty subset with an upper
bound has a least upper bound and every nonempty subset has a greatest lower bound, with its order
topology. Let $W^\top = W \cup \{\top\}$ be $W$ with a new
greatest element $\top$ added, also with its order topology. Then there is a homeomorphism from the
[one-point compactification](../operators/one-point-compactification.md) $W^*$ onto $W^\top$ that is the
identity on $W$ and sends $\infty$ to $\top$.

## Proof

*$W^\top$ is compact.* Every subset of $W^\top$ has a least upper bound: the empty set has $\min W$, a set containing $\top$ or a subset of $W$ without upper bound in $W$ has $\top$,
and a nonempty subset of $W$ bounded in $W$ has its least upper bound in $W$, which is also least in
$W^\top$. Likewise every subset has a greatest lower bound: $\top$ for the empty set and for
$\{\top\}$, and otherwise the greatest lower bound in $W$ of its part in $W$ (which is nonempty and
bounded below by $\min W$). So $W^\top$ is a complete linear order, and it is compact, since
[closed intervals of a conditionally complete linear order are compact](conditionally-complete-order-compact-intervals.md)
and $W^\top = [\min W^\top, \top]$.

*$W^\top$ is a Hausdorff compactification of $W$ with one added point.* The subspace topology of $W$ in
$W^\top$ is the order topology of $W$, since a ray of $W^\top$ meets $W$ in a ray of $W$, in $W$ itself or in the empty set,
and every ray of $W$ is the trace of a ray of $W^\top$. A linearly ordered space is Hausdorff. So
$W^\top$ is a compact Hausdorff space containing $W$ as a subspace with complement the single point
$\top$. In such a space the open sets containing $\top$ are exactly the sets $\{\top\} \cup (W \setminus K)$
with $K$ compact and closed in $W$: if $U \ni \top$ is open, $W^\top \setminus U$ is a closed subset of a
compact space, hence compact, and it lies in $W$; conversely, a compact subset $K$ of $W$ is compact in
$W^\top$, hence closed there, so $W^\top \setminus K$ is open. The open sets not containing $\top$ are the
open sets of $W^\top$ lying in $W$, and these are the open sets of $W$, because $W = W^\top \setminus \{\top\}$
is open in $W^\top$ (the point $\top$ is closed). These are exactly the open sets of $W^*$, so the map that
is the identity on $W$ and sends $\infty$ to $\top$ is a homeomorphism. $\blacksquare$
