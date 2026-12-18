---
name: Connected P-spaces are σ-connected
kind: implication
hypotheses:
- connected
- p-space
conclusion: sigma-connected
status: lean
lean: TopologyByExample.PSpace.sigmaConnected
---
## Statement

Every [connected](../properties/connected.md) [P-space](../properties/p-space.md) is
[σ-connected](../properties/sigma-connected.md).

## Proof

Let $X$ be partitioned into countably many closed sets. The complement of any one part is the
union of the others, a countable union of closed sets, and is closed because $X$ is a P-space.
So every part is clopen, and since $X$ is connected at most one part is nonempty.
$\blacksquare$
