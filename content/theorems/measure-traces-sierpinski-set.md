---
name: 'A Sierpiński set and the existence of a measure refinement of countable extent'
kind: general
concerns:
  properties: [countable-extent, hurewicz, projectively-rothberger, extremally-disconnected]
status: lean
lean: TopologyByExample.BooleanSierpinski.exists_iff
---
## Statement

A [Sierpiński set](../axioms/exists-sierpinski-set.md) exists if and
only if some set of finite outer measure has an uncountable
[measure refinement](measure-traces-closures.md) of
[countable extent](../properties/countable-extent.md).

## Proof

Given a Sierpiński set, some bounded part $S$ is uncountable.
It has positive outer measure, since otherwise it would have
countable intersection with itself. For any measurable hull $P$
of $S$, only a null set of its points fail to accept $P$ by the
[density theorem](measure-traces-density.md). The retained set is
therefore still uncountable and meets each null set countably.
Apply the [subspace classification](measure-traces-classification.md).

Conversely the same classification makes the underlying set of
any such uncountable refinement a Sierpiński set. $\blacksquare$
