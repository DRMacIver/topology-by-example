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

This condition limits all the homology of a space at once: there are finitely many path components, each homology group is finitely generated, and all but finitely many of them vanish. It holds in every [compact CW-complex](../theorems/cw-compact-implies-finitely-generated-homology.md), and in every [acyclic](../theorems/acyclic-implies-finitely-generated-homology.md) space. It guarantees that the Euler characteristic is defined, so that one can ask whether it [vanishes](euler-characteristic-zero.md).
