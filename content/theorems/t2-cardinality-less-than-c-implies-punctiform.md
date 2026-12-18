---
name: Hausdorff spaces of cardinality less than the continuum are punctiform
kind: implication
hypotheses: [t2, cardinality-less-than-c]
conclusion: punctiform
status: lean
lean: TopologyByExample.ClosureSequences.small_punctiform
---
## Statement

Every [Hausdorff](../properties/t2.md) space of
[cardinality less than the continuum](../properties/cardinality-less-than-c.md)
is [punctiform](../properties/punctiform.md).

## Proof

Let $K$ be a compact connected subspace. As a compact Hausdorff space,
$K$ is functionally Hausdorff. Its cardinality is less than the continuum,
so it is [totally separated](functionally-hausdorff-cardinality-less-than-c-implies-totally-separated.md).
Since $K$ is connected, it has at most one point. $\blacksquare$
