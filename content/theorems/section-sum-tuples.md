---
name: Finite interpolation in a marked sum
kind: general
concerns: {properties: [strongly-2-homogeneous, homogeneous, strongly-locally-homogeneous]}
status: lean
lean: TopologyByExample.SectionSum.interpolate
---
## Statement

Let $p$ be free and let $K$ be homogeneous, zero-dimensional and Hausdorff.
For any two equally long finite tuples of distinct points of the
[marked sum](section-sum-density.md) $X(p,a)$, some homeomorphism takes
the first tuple to the second in order. More generally, the homeomorphisms
fixing the complement of an open set act transitively on that open set.

## Proof

Given distinct points $x,y$ of any open set $W$ in the ordinary sum,
an ordinary homeomorphism $t$ sends $x$ to $y$. Use a permutation of the
rows and a homeomorphism of $K$. Take disjoint open neighbourhoods of
$x,y$ inside $W$, each in the row of its point. Choose a clopen
neighbourhood $A$ of $x$ inside the first, with $t(A)$ inside the
second. Exchange these clopen pieces using $t$ and $t^{-1}$, leaving
the complement fixed.

This homeomorphism and its inverse preserve the coarser topology since
outside at most two rows they fix every mark. This proves the assertion
about open sets, as each is open in the ordinary sum. To match the
tuples, match the points one by one, at each step using as $W$ the
complement of the previously matched target points in the ordinary sum. $\blacksquare$
