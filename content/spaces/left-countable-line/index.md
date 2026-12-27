---
name: 'Line with countable left deletions'
family: left-deletion-lines
hypothesis: [countable]
hypothesis_phrase: 'the small sets are the countable sets'
witness:
  I: 'TopologyByExample.LeftDeletion.countable'
witness_proofs:
  countable: rfl
example: 'the rule in which the small sets are the countable sets'
example_name: 'the line with countable left deletions'
order: 1
construction: base
lean:
  module: TopologyByExample.Spaces.LeftExtraStudy
forms:
  subject: 'the line with countable left deletions'
---
## Definition

On $\mathbb R$ take the
[left deletion topology](../../families/left-deletion-lines/index.md)
with the countable ideal at every point. Thus a basic neighbourhood
of $x$ is $U\setminus F$ where $U$ is ordinarily open about $x$
and $F\subseteq(-\infty,x)$ is countable and closed relative to
that ray. Countable sets cannot contain intervals of positive length
and homeomorphisms preserve countability.

## Description

The line is
[$\omega$-Menger](../../families/left-deletion-lines/values/omega-menger.md)
but [not $k$-Lindelöf](../../families/left-deletion-lines/values/k-lindelof.md).
The small sets have empty ordinary interior, so the space
[fails regularity](../../families/left-deletion-lines/values/not-regular.md)
despite being [Hausdorff](../../families/left-deletion-lines/values/t2.md).
