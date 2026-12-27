---
name: Scott sum with an uncountable set of marks admitting simultaneous local constancy
family: marked-scott-sums
hypothesis: [uncountable, admissible]
hypothesis_phrase: '$A$ is uncountable and admits simultaneous local constancy'
witness: {A: TopologyByExample.MarkedScottSum.marks}
witness_proofs:
  uncountable: TopologyByExample.MarkedScottSum.marks_uncountable
  admissible: TopologyByExample.MarkedScottSum.marks_admissible
example: 'a set of $\aleph_1$ marks admitting simultaneous local constancy'
example_name: 'the Lindelöf Scott sum with $\aleph_1$ marks'
order: 4
construction: base
lean:
  module: TopologyByExample.Spaces.MarkedScottSums
forms:
  subject: a Scott sum with uncountably many marks admitting simultaneous local constancy
---
## Definition

In the [Scott sum with marked branches](../../families/marked-scott-sums/index.md),
take an uncountable set $A$ admitting simultaneous local constancy.
The [choice of marked branches](../branch-vectors/results/marking.md)
gives such a set of cardinality $\aleph_1$.

## Description

This [Scott space](../../families/marked-scott-sums/values/scott.md)
is [Lindelöf](../../families/marked-scott-sums/values/lindelof.md)
but [not $k$-Lindelöf](../../families/marked-scott-sums/values/not-k-lindelof.md).
In fact the [same cover](../../families/marked-scott-sums/values/not-omega-lindelof.md)
has no countable subfamily covering all pairs.
