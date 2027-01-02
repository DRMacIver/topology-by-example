---
name: Full transversal dichotomy
role: secondary
counted: false
lean: TopologyByExample.Alpha.FullTransversalDichotomy X
lean_invariant: TopologyByExample.Alpha.fullTransversalDichotomy_iff
definition_note:
  note: >-
    The hitting formulation gives a literal transversal by choosing one point
    from each required row. The chosen set still converges.
  lean: [TopologyByExample.Alpha.fullAt_iff]
forms:
  noun: full transversal dichotomy
  predicate: satisfies the full transversal dichotomy
  negation: fails the full transversal dichotomy
  plural: satisfy the full transversal dichotomy
  plural_negation: fail the full transversal dichotomy
---
## Definition

A set *converges* to $x$ if every neighbourhood of $x$ contains
all but finitely many of its points.

Let $(S_n)_{n\in\mathbb N}$ be pairwise disjoint countably infinite
sets converging to $x$. Call the $S_n$ the *rows*. A *thinning*
chooses an infinite $T_n\subseteq S_n$ for every $n$. A *full transversal* chooses
one point from each $T_n$.

A space satisfies the **full transversal dichotomy** if for each
point $x$ and each such family of rows at least one of the following
holds.

* Some set converging to $x$ contains all but finitely many points
  of $S_n$ for infinitely many $n$.
* Some thinning has no full transversal converging to $x$.

## Motivation

The first alternative is the conclusion of
[$\alpha_{1.5}$](alpha-1-5.md). Thus $\alpha_{1.5}$
[implies the dichotomy](../theorems/alpha-1-5-implies-full-transversal-dichotomy.md).
The dichotomy in turn [upgrades $\alpha_2$ to $\alpha_{1.5}$](../theorems/alpha-2-full-transversal-dichotomy-implies-alpha-1-5.md).
The [space of stars and branches](../spaces/star-branch-space/index.md)
satisfies the full dichotomy and fails the
[partial dichotomy](../spaces/star-branch-space/partial-transversal-dichotomy.md).

When the topology on each nonempty countable subspace is analytic, the
conclusion about cofinitely many points can be strengthened to
[cofinite capture on every row](../theorems/transversal-analytic-subspaces-all-rows.md).
Indeed, if every thinning admits a converging set meeting every
thinned row, one converging set contains all but finitely many
points of each original row, even for overlapping rows.

The [compactified branches of a generalised tower](../theorems/alpha-interval-full.md)
fail the dichotomy. The failure occurs at infinity on rows of finite binary words.

## Infinite products

Under [jointly consistent assumptions](../theorems/transversal-directed-model.md),
both dichotomies can fail on a
[product of $\aleph_1$ countable strongly Fréchet–Urysohn spaces](../theorems/transversal-directed-product.md)
with $\alpha_3$ and the unrestricted full dichotomy. In the same model
there is a countable space whose powers
[first fail both dichotomies at exponent $\aleph_1$](../theorems/transversal-directed-example.md),
strictly below the bounding number.
