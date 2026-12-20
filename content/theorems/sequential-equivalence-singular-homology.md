---
name: Singular homology under bijections preserving sequences
kind: general
concerns:
  properties: [sequential, acyclic, rationally-acyclic, trivial-first-homology, torsion-free-homology, finitely-generated-homology]
status: lean
lean: TopologyByExample.SeqEquiv.homEquiv
---
## Statement

Suppose $e\colon X\to Y$ is a bijection preserving convergent
sequences and their limits in both directions. For any commutative
ring $R$ and any $n\ge0$ there is an isomorphism of $R$-modules
$$H_n(X;R)\cong H_n(Y;R).$$

## Proof

Postcomposition gives [an isomorphism of singular simplicial sets](sequential-equivalence-singular-simplices.md).
Taking free modules gives isomorphisms of chain groups commuting
with the alternating sums of faces. Thus the cycles and boundaries
correspond, giving the isomorphism on homology. $\blacksquare$
