---
name: Scott sum with countably many dense marks
family: marked-scott-sums
hypothesis: [countable, dense]
hypothesis_phrase: '$A$ is countable and dense in $C$'
witness: {A: TopologyByExample.MarkedScottSum.denseMarks}
witness_proofs:
  countable: TopologyByExample.MarkedScottSum.denseMarks_countable
  dense: TopologyByExample.MarkedScottSum.denseMarks_dense
example: 'a countable dense subset of Cantor space'
example_name: 'the Scott sum with countably many dense marks'
order: 3
construction: base
lean:
  module: TopologyByExample.Spaces.MarkedScottSums
forms:
  subject: a Scott sum with countably many dense marks
---
## Definition

Mark a countable dense set of branches in the
[Scott sum with marked branches](../../families/marked-scott-sums/index.md).
Such a set can be chosen by taking one branch from every cylinder of
each finite length.

## Description

The sum [has a countable network](../../families/marked-scott-sums/values/countable-network.md),
so it is [ω-Lindelöf](../../theorems/countable-network-implies-omega-lindelof.md).
Density of the marks prevents
[σ-compactness](../../families/marked-scott-sums/values/not-sigma-compact.md).
