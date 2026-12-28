---
name: 'Line with meagre left deletions'
family: left-deletion-lines
hypothesis: [meagre]
hypothesis_phrase: 'the small sets are the meagre sets'
witness:
  I: 'TopologyByExample.LeftDeletion.category'
witness_proofs:
  meagre: rfl
example: 'the rule in which the small sets are the meagre sets'
example_name: 'the line with meagre left deletions'
order: 2
construction: base
lean:
  module: TopologyByExample.Spaces.LeftExtraStudy
forms:
  subject: 'the line with meagre left deletions'
---
## Definition

On $\mathbb R$ take the
[left deletion topology](../../families/left-deletion-lines/index.md)
with the meagre ideal at every point. A basic neighbourhood of $x$
is $U\setminus F$ where $U$ is ordinarily open about $x$ and
$F\subseteq(-\infty,x)$ is relatively closed there and meagre in the
ordinary line. A meagre set is a countable union of nowhere dense
sets. The ideal contains all countable sets, is invariant under
ordinary homeomorphisms and contains no interval of positive length
by the Baire category theorem.

## Description

The [closed trace of the Cantor staircase](../../families/left-deletion-lines/results/trace.md)
is nowhere dense, hence small. Consequently the line
[is not Menger](../../families/left-deletion-lines/values/not-menger.md).
It also [fails regularity](../../families/left-deletion-lines/values/not-regular.md)
because all small sets have empty ordinary interior.
