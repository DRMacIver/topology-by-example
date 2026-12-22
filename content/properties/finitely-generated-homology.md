---
name: Finitely generated total homology
aliases: [has finitely generated total homology, finite-type bounded homology]
role: secondary
lean: TopologyByExample.FinitelyGeneratedHomologySpace X
lean_invariant: TopologyByExample.Homeomorph.finitelyGeneratedHomologySpace_iff
forms:
  noun: finitely generated total homology
  predicate: has finitely generated total homology
  negation: does not have finitely generated total homology
  plural: have finitely generated total homology
  plural_negation: do not have finitely generated total homology
---
## Definition

A space $X$ **has finitely generated total homology** if there exists a degree
$N \ge 0$ such that $H_n(X; \mathbb{Z}) = 0$ for all $n \ge N$, and
$H_n(X; \mathbb{Z})$ is finitely generated as an abelian group for every
$n \ge 0$.

Every [acyclic](acyclic.md) space has finitely generated total homology.

## Motivation

Finitely generated total homology captures the homological finiteness shared by compact [manifolds](topological-manifold.md) and finite [CW complexes](cw-complex.md), ruling out infinitely many components, infinitely generated homology groups, and unboundedly high-dimensional homology. It ensures that rational homology is finite-dimensional and concentrated in bounded degrees, so that the Euler characteristic is well defined (as used in [vanishing Euler characteristic](euler-characteristic-zero.md)). Together with [torsion-free homology](torsion-free-homology.md), it describes the simplest homological behaviour beyond [acyclic](acyclic.md) spaces.
