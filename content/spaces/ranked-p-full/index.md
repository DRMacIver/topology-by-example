---
name: 'P-spaces of ranked supports with the full support rule'
family: ranked-p-spaces
hypothesis: [full, small]
hypothesis_phrase: 'the full support rule is used and $|A|\le 2^{\mathfrak c}$'
witness:
  A: Unit
  q: TopologyByExample.RankedSigma.Rule.basic TopologyByExample.RankedP.Mode.full
witness_proofs:
  full: rfl
  small: TopologyByExample.RankedP.unit_small
example: '$A$ a singleton'
example_name: 'the P-space of ranked supports with the full support rule and a single tag'
order: 3
construction: base
lean:
  module: TopologyByExample.Spaces.RankedSigmaExamples
forms:
  subject: 'a P-space of ranked supports with the full support rule'
---
## Definition

Take the [space of ranked supports](../../families/ranked-p-spaces/index.md)
$X_f$ with the full support rule and a nonempty tag set
$A$ of size at most $2^{\mathfrak c}$. For example, take a single
tag.

## Description

[Symmetric difference](../../families/ranked-p-spaces/values/full-group.md)
makes the space a topological group. Its
[extent](../../families/ranked-p-spaces/results/extent.md) is
$\mathfrak c$ and its
[Lindelöf degree](../../families/ranked-p-spaces/results/degrees.md)
is $\mathfrak c^+$. The space is
[not meta-Lindelöf](../../families/ranked-p-spaces/values/not-meta-lindelof.md)
and [not a D-space](../../families/ranked-p-spaces/values/full-not-d.md).
