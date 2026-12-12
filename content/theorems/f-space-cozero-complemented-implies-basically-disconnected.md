---
name: Cozero complemented F-spaces are basically disconnected
kind: implication
hypotheses: [f-space, cozero-complemented]
conclusion: basically-disconnected
status: lean
lean: TopologyByExample.fSpace_cozeroComplemented_basicallyDisconnected
---
## Statement

Every [cozero complemented](../properties/cozero-complemented.md)
[F-space](../properties/f-space.md) is [basically disconnected](../properties/basically-disconnected.md).

## Proof

Given a cozero set $U$, choose a disjoint cozero set $V$ with dense union.
Then $\overline{U}$ and $\overline{V}$ are disjoint closed sets covering the
space. Each is therefore open. $\blacksquare$
