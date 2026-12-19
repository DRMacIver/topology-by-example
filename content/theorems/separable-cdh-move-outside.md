---
name: Moving points outside the component of a fixed point
kind: general
concerns:
  properties: [separable, countable-dense-homogeneous]
status: lean
lean: TopologyByExample.HomogeneousCut.move_outside
---
## Statement

In a separable [countable dense homogeneous](../properties/countable-dense-homogeneous.md)
space let $x,y$ be outside the component of $p$. If some homeomorphism
takes $x$ to $y$, one can do so while fixing $p$.

## Proof

If $x,y$ belong to the same component, use the
[finite stabiliser result](separable-cdh-finite-motions.md) on it.
Otherwise $p,x,y$ are in three distinct components. Use
[clopen separators](separable-cdh-quasicomponents.md) to choose disjoint
clopen neighbourhoods $U,V$ of $x,y$ respectively, both missing $p$.
Indeed first separate $x,y$ and then intersect each side with a clopen
neighbourhood of the respective point missing $p$.

Let $e(x)=y$ for a homeomorphism $e$ and put $D=U\cap e^{-1}(V)$.
Use $e$ on $D$, its inverse on $e(D)$ and the identity elsewhere.
These three pieces are clopen and pairwise disjoint, giving a
homeomorphism with the required action. $\blacksquare$
