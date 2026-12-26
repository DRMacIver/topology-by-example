---
name: Cross topologies on cofinite spaces
aliases: [cofinite grids]
parameters: 'two infinite sets $A$ and $B$'
conditions:
  - {id: countable-columns, statement: '$A$ is countable', lean: 'Countable A'}
  - id: countable-rows
    statement: '$B$ is countable'
    lean: 'Countable B'
    implies: [at-most-continuum-rows]
    implies_proof: 'Cardinal.mk_le_aleph0.trans Cardinal.aleph0_le_continuum'
  - {id: uncountable-columns, statement: '$A$ is uncountable', lean: 'Uncountable A'}
  - {id: uncountable-rows, statement: '$B$ is uncountable', lean: 'Uncountable B'}
  - id: large-columns
    statement: '$|A|\geq\mathfrak c$'
    lean: '𝔠 ≤ #A'
    implies: [uncountable-columns]
    implies_proof: 'TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_large_columns'
  - id: large-rows
    statement: '$|B|\geq\mathfrak c$'
    lean: '𝔠 ≤ #B'
    implies: [uncountable-rows]
    implies_proof: 'TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_large_rows'
  - id: continuum-columns
    statement: '$|A|=\mathfrak c$'
    lean: '#A = 𝔠'
    implies: [large-columns]
    implies_proof: 'h_continuum_columns.ge'
  - id: at-most-continuum-rows
    statement: '$|B|\leq\mathfrak c$'
    lean: '#B ≤ 𝔠'
lean:
  binders: '(A : Type) (B : Type) [Infinite A] [Infinite B]'
  space: TopologyByExample.CofiniteCross.Grid A B
  module: TopologyByExample.Spaces.CofiniteCrosses
references:
  - source: karlova-mykhaylyuk-2016-cross
    locator: '§2, Propositions 2.1–2.4, and Corollary 3.2'
    note: 'The cross topology and its compact sets. Corollary 3.2 treats connectedness after finite deletions in the product topology.'
  - source: caruvana-clontz-holshouser-2024-selection
    locator: '§§2–3'
    note: 'Selection games on open covers of compact sets.'
forms:
  subject: a cross topology on two infinite cofinite spaces
---
## Definition

Give the infinite sets $A$ and $B$ the [cofinite topology](../cofinite-topology/index.md).
On $A\times B$ use the **cross topology**. A set is open if its intersection
with every column $\{a\}\times B$ and every row $A\times\{b\}$ is either
empty or cofinite in that line. Write $G(A,B)$ for the resulting space.

These conditions are preserved by unions and finite intersections. Both
projections are continuous, and a map out of the grid is continuous exactly
when it is [continuous on each line](results/separate-continuity.md).

## Description

The [compact sets](results/compact-sets.md) are exactly the subsets of
finite unions of lines. With [countably many rows](values/strategically-k-rothberger.md),
the second player wins the $k$-Rothberger game. Each response can cover
a fixed column and will then miss at most countably many points. The player
can keep track of their columns and cover them on later turns.

With [uncountably many columns](values/not-hemicompact.md) no countable
sequence of compact sets is cofinal. A *compact testing sequence* is an increasing sequence
of compact sets $K_n$ covering the space such that a set is closed whenever
its intersection with each $K_n$ is closed in $K_n$. In particular the
[grid with countably many rows and continuum many columns](../../spaces/cofinite-cross-countable-rows/index.md)
is strategically $k$-Rothberger and [symmetrizable](values/symmetrizable.md),
but has no [compact testing sequence](values/not-k-omega-1-space.md).
With [both sets of labels uncountable](values/not-lindelof.md), even the
Lindelöf property fails.

Every such grid is [hyperconnected](values/hyperconnected.md) and
[locally connected](values/locally-connected.md).
Its [path components](results/paths.md) depend on the cardinalities
of the two factors.
