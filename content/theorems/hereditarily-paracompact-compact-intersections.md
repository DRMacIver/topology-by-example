---
name: 'Sequentially closed sets in hereditarily paracompact spaces'
kind: general
concerns:
  properties: [hereditarily-paracompact, sequential, compact]
status: lean
lean: TopologyByExample.CompactRadialLayers.stable_hp
---
## Statement

Let $A$ be sequentially closed in a
[hereditarily paracompact](../properties/hereditarily-paracompact.md) space $X$.

1. The set $A\cap C$ is compact for every compact $C\subseteq X$.
2. Every sequence in $A$ has a subsequence all of whose cluster points in $X$ lie in $A$.

## Proof

A compact subspace $C$ is [sequentially compact](countably-compact-hereditarily-paracompact-implies-sequentially-compact.md).
Given a sequence in $A\cap C$, take a subsequence converging to a
point of $C$. Its limit belongs to $A$ as well. Thus $A\cap C$ is
sequentially compact, hence countably compact. As a subspace it is
paracompact, so it is [compact](paracompact-countably-compact-implies-compact.md).

For the second assertion take the closure $D$ of the range of the
given sequence. It is separable and hereditarily paracompact, hence
[hereditarily Lindelöf](separable-hereditarily-paracompact-implies-hereditarily-lindelof.md).
Apply the [subsequence result for hereditarily Lindelöf spaces](sequentially-closed-compact-intersections.md)
to $A\cap D$ in $D$. Since $D$ is closed, all cluster points in $X$
of the resulting subsequence are cluster points in $D$.
$\blacksquare$
