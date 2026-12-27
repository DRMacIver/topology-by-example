---
name: 'P-spaces of ranked supports with the sparse support rule'
family: ranked-p-spaces
hypothesis: [sparse, small]
hypothesis_phrase: 'the sparse support rule is used and $|A|\le 2^{\mathfrak c}$'
witness:
  A: Unit
  q: TopologyByExample.RankedSigma.Rule.basic TopologyByExample.RankedP.Mode.sparse
witness_proofs:
  sparse: rfl
  small: TopologyByExample.RankedP.unit_small
example: '$A$ a singleton'
example_name: 'the P-space of ranked supports with the sparse support rule and a single tag'
order: 2
construction: base
lean:
  module: TopologyByExample.Spaces.RankedSigmaExamples
forms:
  subject: 'a P-space of ranked supports with the sparse support rule'
---
## Definition

Take the [space of ranked supports](../../families/ranked-p-spaces/index.md)
$X_s$ with the sparse support rule and a nonempty tag set
$A$ of size at most $2^{\mathfrak c}$. For example, take a single
tag.

## Description

The space has [Lindelöf degree $\mathfrak c$](../../families/ranked-p-spaces/results/degrees.md)
and [fails the D property](../../families/ranked-p-spaces/values/sparse-not-d.md).
Under [CH](../../axioms/ch.md) this gives an
[ultraparacompact Tychonoff P-space of Lindelöf degree $\aleph_1$ without the D property](../../families/ranked-p-spaces/results/martinez.md).
