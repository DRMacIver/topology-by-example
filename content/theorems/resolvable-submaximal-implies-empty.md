---
name: Nonempty resolvable spaces are not submaximal
kind: implication
hypotheses: [resolvable]
conditions: [nonempty]
conclusion: ~submaximal
status: lean
lean: TopologyByExample.ResolvableSpace.not_submaximal
---
## Statement

A nonempty [resolvable](../properties/resolvable.md) space cannot be
[submaximal](../properties/submaximal.md).

## Proof

Let $A$ and $B$ be two disjoint dense sets. Since the space is nonempty,
$A$ is nonempty. If $A$ were open, it would meet $B$. Thus $A$ is a dense
set which is not open. $\blacksquare$
