---
name: Nonempty ultraconnected P-spaces are weakly contractible
kind: implication
hypotheses: [p-space, ultraconnected]
conditions: [nonempty]
conclusion: weakly-contractible
status: lean
lean: TopologyByExample.PSpace.weakContractible_of_ultraconnected
---
## Statement

Every nonempty [ultraconnected](../properties/ultraconnected.md)
[P-space](../properties/p-space.md) is
[weakly contractible](../properties/weakly-contractible.md).

## Proof

Every sphere $S^n$ with $n\geq 0$ is compact and sequential, so all
maps from it into such a space
[are nullhomotopic](ultraconnected-p-space-compact-sequential-nullhomotopy.md).
$\blacksquare$
