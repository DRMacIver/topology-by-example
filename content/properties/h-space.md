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

An H-space has a multiplication with a unit up to homotopy, which is what remains of a [topological group](../theorems/admits-group-implies-h-space.md) when only homotopy matters. This weak structure still has algebraic consequences: a [path connected H-space has abelian fundamental groups](../theorems/path-connected-h-space-implies-abelian-fundamental-group.md). The [figure eight](../spaces/figure-eight/index.md) therefore admits no such structure. The [unit interval](../spaces/unit-interval/index.md) is an H-space, like every [linearly ordered space with a complete order](complete-linearly-orderable.md), but admits no topological group structure.
