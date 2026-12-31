---
name: Sparse towers of length 𝔟 under 𝔭 = 𝔟
kind: general
status: lean
lean: TopologyByExample.Alpha.SparseScale.exists_tower
---
## Statement

Suppose the [pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md)
$\mathfrak p$ equals the
[bounding number](../axioms/bounding-number-aleph-one.md) $\mathfrak b$.
There is an almost decreasing family $(x_\alpha)_{\alpha<\mathfrak b}$
of distinct infinite subsets of $\mathbb N$ such that for each
strictly increasing sequence $(m_i)$ of natural numbers, arbitrarily
late $x_\alpha$ miss infinitely many intervals $(m_i,m_{i+1})$.
Such a family is called a *sparse tower*.

## Proof

Take a [bounding scale](bounding-scales.md) $(f_\alpha)$.
At stage $\alpha$ the earlier sets have infinite finite intersections
since they decrease modulo finite sets. There are fewer than
$\mathfrak p$ of them, so take an infinite pseudo-intersection $P$.
Choose an infinite subset $x_\alpha$ of $P$ whose increasing enumeration
$u_\alpha$ exceeds $f_\alpha$ pointwise, leaving infinitely many points
of $P$ unused. This guarantees strict decrease modulo finite sets.

Fix $(m_i)$. If after some stage each $x_\alpha$ met all but finitely
many of the intervals, then eventually $u_\alpha(n)\le m_{2n}$ for
each such $\alpha$. Indeed, for large $n$ more than $n$ of the first
$2n$ intervals supply distinct elements of $x_\alpha$. The map
$n\mapsto m_{2n}$ would eventually dominate each function on a tail
of the scale and hence every member, a contradiction. $\blacksquare$
