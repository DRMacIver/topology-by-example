---
name: A sequence-preserving bijection identifies singular simplicial sets
kind: general
concerns:
  properties: [sequential, acyclic, torsion-free-homology]
status: lean
lean: TopologyByExample.SeqEquiv.singularIso
---
## Statement

Let $e\colon X\to Y$ be a bijection preserving convergent sequences
and their limits in both directions. Postcomposition with $e$ gives
an isomorphism of singular simplicial sets.

## Proof

A map from a [sequential space](../properties/sequential.md)
is continuous if it preserves convergence to each limit, since
inverse images of closed sets then contain all their sequential
limits. Thus postcomposition with $e$ or $e^{-1}$ takes continuous
maps from sequential domains to continuous maps. This applies to
every standard simplex, which is metrizable. The two operations
are inverse bijections and commute with precomposition by every
simplicial operator, in particular all faces and degeneracies. $\blacksquare$
