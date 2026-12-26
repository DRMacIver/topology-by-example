---
name: Regular countably paracompact spaces are pseudonormal
kind: implication
hypotheses: [regular, countably-paracompact]
conclusion: pseudonormal
status: lean
lean: TopologyByExample.PseudonormalSpace.of_regular_countablyParacompact
---
## Statement

Every [regular](../properties/regular.md)
[countably paracompact](../properties/countably-paracompact.md) space
is [pseudonormal](../properties/pseudonormal.md).

## Proof

If $A$ and $B$ are disjoint closed sets and $A$ is countable, then $A$
is [Lindelöf](countable-implies-lindelof.md). Hence the two sets have
[disjoint open neighbourhoods](regular-countably-paracompact-lindelof-separation.md).
$\blacksquare$
