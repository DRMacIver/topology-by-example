---
name: 'Line with null left deletions'
family: left-deletion-lines
hypothesis: [null-sets]
hypothesis_phrase: 'the small sets are the Lebesgue null sets'
witness:
  I: 'TopologyByExample.LeftDeletion.null'
witness_proofs:
  null-sets: rfl
example: 'the rule in which the small sets are the Lebesgue null sets'
example_name: 'the line with null left deletions'
order: 3
construction: base
lean:
  module: TopologyByExample.Spaces.LeftExtraStudy
forms:
  subject: 'the line with null left deletions'
---
## Definition

On $\mathbb R$ take the
[left deletion topology](../../families/left-deletion-lines/index.md)
with the Lebesgue null ideal at every point. A basic neighbourhood
of $x$ is $U\setminus F$ where $U$ is ordinarily open about $x$
and $F\subseteq(-\infty,x)$ is relatively closed there and has
Lebesgue measure zero. Countable sets are null and intervals of positive
length are not. A Lipschitz map preserves nullity by the interval
covering definition of outer measure.

## Description

The [closed trace of the Cantor staircase](../../families/left-deletion-lines/results/trace.md)
is null, which gives [failure of the Menger property](../../families/left-deletion-lines/values/not-menger.md).
The line is [strongly Choquet](../../families/left-deletion-lines/values/strongly-choquet.md).
It [fails regularity](../../families/left-deletion-lines/values/not-regular.md)
since null sets have empty ordinary interior.
