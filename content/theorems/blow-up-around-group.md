---
name: Preserving a fundamental group through the manifold of pairs and blow-up
kind: general
concerns: {properties: [simply-connected, finite-fundamental-group, abelian-fundamental-group, torsion-free-fundamental-group]}
status: lean
lean: TopologyByExample.BlowUp.Around.pi
---
## Statement

Let $P$ be a nonempty finite order with path-connected realisation. Let $d$
be a multiple of four greater than $\#P$. For every point $x$ of
the [blow-up $B$ around $P$](../families/order-complex-blow-ups/index.md),
there is $y\in |P|$ such that $\pi_1(B,x)\cong\pi_1(|P|,y)$.

## Proof

The enlarged vertex set has $d+3$ elements, so at least four
are unused. The [projection onto the first face](../families/manifold-products/values/connected.md)
gives the fundamental group of the subdivided order complex
and path connectedness of the pair manifold. It also has
[charts of dimension $d$](../families/manifold-products/values/homogeneous.md).
The [blow-up is path connected](../families/order-complex-blow-ups/values/connected.md),
so [blow-down preserves the fundamental group](blow-up-fundamental-group.md).
Compose the two isomorphisms. $\blacksquare$
