---
name: 'The circle target and integer winding numbers'
order: 17
status: lean
lean: TopologyByExample.IdealPoint.Ranked.round_group
---
## Statement

For the circle group $\mathbb T$ and every $f\in C_p(X,\mathbb T)$,
$$
 \pi_1(C_p(X,\mathbb T),f)\ \cong\
 \{u\in\mathbb Z^X: |\{x:u(x)\ne0\}|\leq\aleph_0\}.
$$

## Proof

The function space is [path connected](paths.md), so it suffices
to work at the constant identity. Use the winding number
isomorphism for each circle in the [coordinate injection](loops.md).
The coordinates here record the value at $p$ and the differences
from that value at the labels. The [range calculation](loop-range.md)
gives exactly the indicated group. $\blacksquare$
