---
name: Rational projective homology from a rationally acyclic order complex
kind: general
concerns: {properties: [rationally-acyclic, euler-characteristic-zero]}
status: lean
lean: TopologyByExample.BlowUp.Around.rational
---
## Statement

Suppose a finite order $P$ has rationally acyclic order complex
and let $d$ be a multiple of four greater than $\#P$.
The positive rational homology of the
[blow-up around $P$](../families/order-complex-blow-ups/index.md)
is one-dimensional in degrees $2,4,\ldots,d$ and zero otherwise.

## Proof

The [sphere decomposition](blow-up-around-order.md) gives
one rational generator in degree $d$ and no other positive
rational homology before blowing up. By the
[blow-up splitting](blow-up-homology.md), the extra summand is
the positive homology of $\mathbb{CP}^{d/2-1}$, supplying a
[generator in degrees $2,4,\ldots,d-2$](../families/complex-projective-spaces/results/homology.md).
$\blacksquare$
