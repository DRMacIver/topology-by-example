---
name: 'P-spaces of ranked supports with the countable support rule'
family: ranked-p-spaces
hypothesis: [countable, small]
hypothesis_phrase: 'the countable support rule is used and $|A|\le 2^{\mathfrak c}$'
witness:
  A: Unit
  q: TopologyByExample.RankedSigma.Rule.basic TopologyByExample.RankedP.Mode.countable
witness_proofs:
  countable: rfl
  small: TopologyByExample.RankedP.unit_small
example: '$A$ a singleton'
example_name: 'the P-space of ranked supports with the countable support rule and a single tag'
order: 1
construction: base
lean:
  module: TopologyByExample.Spaces.RankedSigmaExamples
forms:
  subject: 'a P-space of ranked supports with the countable support rule'
---
## Definition

Take the [space of ranked supports](../../families/ranked-p-spaces/index.md)
$X_c$ with the countable support rule and a nonempty tag set
$A$ of size at most $2^{\mathfrak c}$. For example, take a single
tag.

## Description

The [D property](../../families/ranked-p-spaces/values/countable-d.md)
and [ultraparacompactness](../../families/ranked-p-spaces/values/countable-ultraparacompact.md)
both follow from a locally constant choice of centres.
[Symmetric difference](../../families/ranked-p-spaces/values/countable-group.md)
makes the space a topological group.
