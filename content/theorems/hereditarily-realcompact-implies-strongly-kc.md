---
name: 'Hereditarily realcompact spaces are strongly KC'
kind: implication
hypotheses: [hereditarily-realcompact]
conclusion: strongly-kc
status: lean
lean: TopologyByExample.SatC.stronglyKC_of_hereditarilyRealcompact
---
## Statement

Every [hereditarily realcompact](../properties/hereditarily-realcompact.md) space is
[strongly KC](../properties/strongly-kc.md): each countably compact subspace is closed.

## Proof

Let $X$ be hereditarily realcompact. Then $X$ is [realcompact](hereditarily-realcompact-implies-realcompact.md),
hence [Hausdorff](realcompact-implies-hausdorff.md). Let $A\subseteq X$ be countably compact. Being countably
compact, $A$ is [pseudocompact](countably-compact-implies-pseudocompact.md), and being a subspace of $X$ it is
realcompact. A pseudocompact realcompact space is [compact](realcompact-pseudocompact-implies-compact.md), so $A$
is a compact subset of a Hausdorff space, hence closed. $\blacksquare$
