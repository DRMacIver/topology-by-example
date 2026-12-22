---
name: Admits an H-space structure
aliases: [H-space]
role: secondary
lean: TopologyByExample.AdmitsHSpaceStructure X
lean_invariant: TopologyByExample.Homeomorph.admitsHSpaceStructure_iff
forms:
  noun: an H-space structure
  predicate: admits an H-space structure
  negation: does not admit an H-space structure
  plural: admit an H-space structure
  plural_negation: do not admit an H-space structure
---
## Definition

A space $X$ **admits an H-space structure** if there exist a basepoint
$e \in X$ and a continuous multiplication $\mu : X \times X \to X$ with
$\mu(e, e) = e$ such that the left and right translations $x \mapsto \mu(e, x)$
and $x \mapsto \mu(x, e)$ are both homotopic to $\mathrm{id}_X$ relative to
$\{e\}$.

Every space that [admits a topological group structure](admits-topological-group-structure.md)
admits an H-space structure, and every nonempty [path connected](path-connected.md)
space admitting an H-space structure has an
[abelian fundamental group](abelian-fundamental-group.md).

## Motivation

H-spaces are the homotopy-theoretic generalisation of [topological groups](admits-topological-group-structure.md), replacing strict associativity, inverses, and unit laws with a continuous multiplication that has a homotopy identity. They arise naturally as loop spaces and [contractible](contractible.md) spaces, and include the $7$-sphere $S^7$ (via octonion multiplication), which is an H-space but not a topological group. Admitting an H-space structure imposes strong algebraic constraints on cohomology and homotopy, such as the Hopf theorem on rational cohomology and the commutativity of the fundamental group.
