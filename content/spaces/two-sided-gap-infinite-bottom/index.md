---
name: Two-sided gap space with an infinite initial left layer
aliases: [two-sided gap space with an infinite bottom layer]
family: two-sided-gaps
hypothesis: [infinite-bottom]
order: 1
witness: {G: TopologyByExample.TwoSidedGap.towerPartition}
witness_proofs: {infinite-bottom: TopologyByExample.TwoSidedGap.infinite_bottom}
example: 'the partition of the shifted complements of a tower of least length, including the initial pair'
example_name: the two-sided gap space from the full partition
construction: base
lean:
  module: TopologyByExample.Spaces.TwoSidedGapExamples
references:
  - source: bardyla-nyikos-zdomskyy-2025
    locator: 'Lemma 6.1, p. 15 of the preprint'
    note: 'the two-sided topology with infinite initial left layer'
forms:
  subject: a two-sided gap space with an infinite initial left layer
---
## Definition

Take a [two-sided gap space](../../families/two-sided-gaps/index.md) with
$A_0$ infinite. For example, use the
[partition of the shifted tower complements](../../families/two-sided-gaps/results/partition.md)
at every countable ordinal, including $0$.

## Description

The [ordinal sides](../../families/two-sided-gaps/results/ordinal-sides.md)
witness [nonnormality](../../families/two-sided-gaps/values/not-normal.md).
The infinite set $A_0$ of isolated natural points prevents
[pseudocompactness](../../families/two-sided-gaps/values/not-pseudocompact.md).
