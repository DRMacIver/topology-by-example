---
name: Rationals with an ascending natural-number chain
construction: base
lean:
  type: TopologyByExample.QPlusNatChain.Space
  module: TopologyByExample.Spaces.QPlusNatChain
---
## Definition

Fix an injection $\iota : \mathbb{Q} \to \mathbb{N}$ and let $X = \mathbb{Q} \sqcup \mathbb{N}$. A subset $U \subseteq X$ is open if and only if $U \cap \mathbb{Q}$ is open in the usual topology on $\mathbb{Q}$ and, whenever $k \in U \cap \mathbb{N}$, we have $\{m \in \mathbb{N} : m < k\} \subseteq U$ and $\{q \in \mathbb{Q} : \iota(q) \le k\} \subseteq U$.

## Description

The space is [ultraconnected](ultraconnected.md) and [completely normal](completely-normal.md), but [not weakly locally compact](weakly-locally-compact.md).
