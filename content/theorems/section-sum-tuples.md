---
name: 'Homeomorphisms of marked sums of a homogeneous zero-dimensional Hausdorff space match any two finite tuples of distinct points'
kind: general
concerns: {properties: [strongly-2-homogeneous, homogeneous, strongly-locally-homogeneous]}
status: lean
lean: TopologyByExample.SectionSum.transitive
---
## Statement

Let $p$ be a [free ultrafilter](../glossary/filter-and-ultrafilter.md) on
$\mathbb N$ and let $X(p,a)$ be a [marked sum](section-sum-density.md) of
copies of a [Hausdorff](../properties/t2.md),
[zero-dimensional](../properties/zero-dimensional.md) and
[homogeneous](../properties/homogeneous.md) space $K$.

* If $x_1,\ldots,x_n$ are distinct points of $X(p,a)$ and so are
  $y_1,\ldots,y_n$, then some homeomorphism $h$ of $X(p,a)$ onto itself
  satisfies $h(x_i)=y_i$ for every $i$.
* If $W$ is open in $X(p,a)$ and $x,y\in W$, then some homeomorphism of
  $X(p,a)$ onto itself takes $x$ to $y$ and fixes every point outside $W$.

## Proof

Given distinct points $x,y$ of any open set $W$ in the ordinary sum,
some homeomorphism $t$ of the ordinary sum sends $x$ to $y$: combine a
permutation of the rows with a homeomorphism of $K$. Take disjoint open neighbourhoods of
$x,y$ inside $W$, each in the row of its point. Choose a clopen
neighbourhood $A$ of $x$ inside the first, with $t(A)$ inside the
second. Exchange these clopen pieces using $t$ and $t^{-1}$, leaving
the complement fixed.

This homeomorphism and its inverse preserve the coarser topology since
outside at most two rows they fix every mark. This proves the assertion
about open sets, as each is open in the ordinary sum. To match the
tuples, match the points one by one, at each step using as $W$ the
complement of the previously matched target points in the ordinary sum. $\blacksquare$

In particular $X(p,a)$ is
[strongly 2-homogeneous](../properties/strongly-2-homogeneous.md) and
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).
