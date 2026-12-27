---
name: "Generalized ordered Q-spaces are totally disconnected"
kind: implication
hypotheses: [go-space, every-subset-gdelta]
conclusion: totally-disconnected
status: lean
lean: TopologyByExample.EverySubsetGDelta.totallyDisconnected
---
## Statement

Every [generalized ordered space](../properties/go-space.md) which is
a [Q-space](../properties/every-subset-gdelta.md) is
[totally disconnected](../properties/totally-disconnected.md).

## Proof

Let $C$ be a connected subspace. Restricting the order and the
convex neighbourhood bases to $C$ makes $C$ a generalized ordered
space, so it is [linearly orderable](go-space-connected-implies-linearly-orderable.md).
It is therefore [locally compact](connected-linearly-orderable-implies-locally-compact.md)
and [Hausdorff](linearly-orderable-implies-t2.md).
It remains [a Q-space](continuous-injections-every-subset-gdelta.md),
so it is [scattered](weakly-locally-compact-t2-every-subset-gdelta-imply-scattered.md).
Being [totally disconnected](scattered-t1-implies-totally-disconnected.md)
and connected, $C$ has at most one point. $\blacksquare$
