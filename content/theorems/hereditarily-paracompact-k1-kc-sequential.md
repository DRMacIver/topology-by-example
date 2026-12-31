---
name: 'Hereditarily paracompact KC $k_1$-spaces are sequential'
kind: implication
hypotheses: [hereditarily-paracompact, kc-space, k1-space]
conclusion: sequential
status: lean
lean: TopologyByExample.CompactRadialLayers.sequential_hp_kc
---
## Statement

Every [hereditarily paracompact](../properties/hereditarily-paracompact.md),
[KC](../properties/kc-space.md) [$k_1$-space](../properties/k1-space.md)
is [sequential](../properties/sequential.md).

## Proof

Let $A$ be sequentially closed. Its intersection with each compact
subspace $C$ is [compact](hereditarily-paracompact-compact-intersections.md),
hence closed by the KC property. In particular it is closed in $C$.
The $k_1$ test now shows that $A$ is closed. $\blacksquare$
