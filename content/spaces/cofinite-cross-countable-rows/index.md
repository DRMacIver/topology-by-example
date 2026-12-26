---
name: Cofinite grid with countably many rows and continuum many columns
aliases: [cofinite cross topology on the reals and the natural numbers]
family: cofinite-crosses
hypothesis: [continuum-columns, countable-rows]
hypothesis_phrase: '$|A|=\mathfrak c$ and $B$ is countably infinite'
witness: {A: ℝ, B: ℕ}
witness_proofs:
  continuum-columns: Cardinal.mk_real
example: 'the reals as column labels and the natural numbers as row labels'
example_name: the cofinite grid on the reals and the natural numbers
order: 2
construction: base
lean:
  module: TopologyByExample.Spaces.CofiniteCrosses
forms:
  subject: the cofinite grid with countably many rows and continuum many columns
---
## Definition

In the [cross topology](../../families/cofinite-crosses/index.md)
on $A\times B$ take $|A|=\mathfrak c$ and $B$ countably infinite.
For example, use $\mathbb R\times\mathbb N$ with the cofinite topology
in both directions.

## Description

The rows are exactly the [path components](../../families/cofinite-crosses/results/path-components.md).
They give a countable cover by [compact](../../families/cofinite-crosses/values/sigma-compact.md)
sets, but the columns prevent any [compact testing sequence](../../families/cofinite-crosses/values/not-k-omega-1-space.md).

The grid is [symmetrizable](../../families/cofinite-crosses/values/symmetrizable.md)
and hence [weakly first countable](../../families/cofinite-crosses/values/weakly-first-countable.md).
The second player has a [winning strategy in the $k$-Rothberger game](../../families/cofinite-crosses/values/strategically-k-rothberger.md).
In particular the grid is [$k$-Rothberger](../../theorems/strategically-k-rothberger-implies-k-rothberger.md)
and [$k$-Menger](../../theorems/k-rothberger-implies-k-menger.md).
