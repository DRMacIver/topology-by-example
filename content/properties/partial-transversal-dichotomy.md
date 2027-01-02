---
name: Partial transversal dichotomy
role: secondary
counted: false
lean: TopologyByExample.Alpha.PartialTransversalDichotomy X
lean_invariant: TopologyByExample.Alpha.partialTransversalDichotomy_iff
definition_note:
  note: >-
    The hitting formulation gives a literal transversal by choosing one point
    from each required row. The chosen set still converges.
  lean: [TopologyByExample.Alpha.partialAt_iff]
forms:
  noun: partial transversal dichotomy
  predicate: satisfies the partial transversal dichotomy
  negation: fails the partial transversal dichotomy
  plural: satisfy the partial transversal dichotomy
  plural_negation: fail the partial transversal dichotomy
---
## Definition

A set *converges* to $x$ if every neighbourhood of $x$ contains
all but finitely many of its points.

Let $(S_n)_{n\in\mathbb N}$ be pairwise disjoint countably infinite
sets converging to $x$. Call the $S_n$ the *rows*. A *thinning*
chooses an infinite $T_n\subseteq S_n$ for every $n$. An *infinite partial transversal*
chooses one point from each $T_n$ for $n$ in some infinite
$I\subseteq\mathbb N$.

A space satisfies the **partial transversal dichotomy** if for each
point $x$ and each such family of rows at least one of the following
holds.

* Some set converging to $x$ meets $S_n$ in an infinite set for infinitely many $n$.
* Some thinning has no infinite partial transversal converging to $x$.

## Motivation

The first alternative is the conclusion of
[$\alpha_3$](alpha-3.md) for disjoint rows. Thus $\alpha_3$
[implies the dichotomy](../theorems/alpha-3-implies-partial-transversal-dichotomy.md).
The dichotomy in turn [upgrades $\alpha_4$ to $\alpha_3$](../theorems/alpha-4-partial-transversal-dichotomy-implies-alpha-3.md).
The [tagged level compactum](../spaces/tagged-level-compactum/index.md)
has [$\alpha_3$](../spaces/tagged-level-compactum/alpha-3.md) and
[fails the full dichotomy](../spaces/tagged-level-compactum/full-transversal-dichotomy.md).

The property can survive taking a square and
[fail on the cube](../theorems/transversal-cutoff-cube.md).
In fact any integer $k\ge 2$ can be the
[first power where it fails](../theorems/transversal-cutoff-powers.md),
even for a countably infinite Hausdorff Fréchet–Urysohn space with
one nonisolated point.

If every nonempty countable subspace is Fréchet–Urysohn and has analytic
topology, then [both dichotomies hold](../theorems/transversal-analytic-frechet-subspaces.md).
Under the same hypothesis, whenever the first alternative of the partial
dichotomy fails for a family of rows, one can
[witness the second by deleting finitely many points per row](../theorems/transversal-thinning-on-supports.md).

## Infinite powers

The first failure can occur at the
[countable power](../theorems/transversal-path-powers.md) or at the
[first uncountable power](../theorems/transversal-uncountable-powers.md).
In both constructions the full dichotomy holds precisely in powers with
fewer than $\mathfrak b$ coordinates, where $\mathfrak b$ is the
[bounding number](../theorems/bounding-dominating-splitting-numbers.md).

It is also consistent that
[both dichotomies first fail at $\aleph_1<\mathfrak b$](../theorems/transversal-directed-example.md).
The [model for the hypotheses](../theorems/transversal-directed-model.md)
uses a random extension.
