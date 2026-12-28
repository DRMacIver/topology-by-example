---
name: Cofinite rows with a limit for each sequence
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RowLimits.Sparse
  module: TopologyByExample.Spaces.CofiniteRowExamples
forms:
  subject: the cofinite rows with a limit for each sequence
---
## Definition

Put $I=\mathcal P(\mathcal P(\mathbb R))$. Take the sum of copies
$R_i=\{i\}\times\mathbb N$ of the
[cofinite natural numbers](../cofinite-naturals/index.md) for $i\in I$.
For every sequence $s:\mathbb N\to I$ add a point $p_s$ with basic
neighbourhoods
$$
\{p_s\}\cup\{(i,n):i\in\operatorname{ran}s,\ n\ge k\},\qquad k\in\mathbb N.
$$
Taking the larger threshold refines any two such neighbourhoods of
$p_s$. Their traces on rows are open in the cofinite topology.

## Description

The space is [locally countable](locally-countable.md) and
[$\sigma$-closed-discrete](sigma-closed-discrete.md). Given a sequence
of nonempty open sets one can [select a convergent sequence](selectively-sequentially-pseudocompact.md)
from them. The space is therefore [compact-bounded](compact-bounded.md).
Still, a point $p_s$ for each constant sequence obstructs
[star-Lindelöfness](star-lindelof.md).
