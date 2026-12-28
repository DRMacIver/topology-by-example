---
name: Every KC $\Delta$-space is strongly KC
kind: implication
hypotheses: [delta-set-space, kc-space]
conclusion: strongly-kc
status: lean
lean: TopologyByExample.DeltaSetSpace.stronglyKC
---
## Statement

Every [KC](../properties/kc-space.md)
[$\Delta$-space](../properties/delta-set-space.md) is
[strongly KC](../properties/strongly-kc.md).

## Proof

Let $K$ be a countably compact subspace. The inclusion is a continuous
injection, so $K$ is [a $\Delta$-space](delta-set-space-continuous-injections.md).
It is therefore [compact](countably-compact-delta-set-space-imply-compact.md),
and the KC property of the ambient space makes it closed. $\blacksquare$
