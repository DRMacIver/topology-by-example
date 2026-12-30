---
name: Pseudocompactness from clopen separation and a fixed-point-free homeomorphism
kind: implication
hypotheses: [countable-homeomorphism-group, strongly-zero-dimensional, ~homeomorphism-fixed-point-property]
conclusion: pseudocompact
status: lean
lean: TopologyByExample.ClopenPartitions.pseudocompact
---
## Statement

Suppose $X$ is [strongly zero-dimensional](../properties/strongly-zero-dimensional.md)
and has [only countably many homeomorphisms](../properties/countable-homeomorphism-group.md).
If [one of them is fixed-point-free](../properties/homeomorphism-fixed-point-property.md),
then $X$ is [pseudocompact](../properties/pseudocompact.md).

## Proof

Since the group is countable and some homeomorphism has no fixed point,
[every locally constant function has finite image](countable-homeomorphism-group-fixed-point-free-clopen-partition.md).
In a strongly zero-dimensional space this
[implies pseudocompactness](strongly-zero-dimensional-clopen-partitions-pseudocompact.md).
$\blacksquare$
