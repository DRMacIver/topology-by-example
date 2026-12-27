---
name: Vanishing Euler characteristic is determined by convergent sequences
kind: general
concerns:
  properties: [euler-characteristic-zero, sequential]
status: lean
lean: TopologyByExample.SeqEquiv.euler_iff
---
## Statement

If a bijection $e\colon X\to Y$ preserves convergent sequences
and their limits in both directions, then $X$ has
[Euler characteristic zero](../properties/euler-characteristic-zero.md)
if and only if $Y$ does.

## Proof

The [isomorphisms of singular homology](sequential-equivalence-singular-homology.md)
over $\mathbb Q$ transfer finite dimensionality in each degree
and vanishing above any given bound. When these finiteness conditions
hold the two alternating sums agree term by term. $\blacksquare$
