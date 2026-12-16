---
name: "Fork with fortissimo tips"
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨TopologyByExample.ForkTips.centre⟩"}
lean:
  type: "TopologyByExample.ForkTips"
  module: TopologyByExample.Spaces.General.Bundle28
forms:
  subject: "the fork with fortissimo tips"
---
## Definition

Let $F$ be the [fortissimo space on $\mathbb{R}$](../fortissimo-uncountable/index.md). The underlying
set consists of a centre $c$, a tip $t_s$ and an edge point $e_s$ for each $s \in F$. A set $U$ is
open when the sets $\{s : t_s \in U\}$ and $\{s : e_s \in U\}$ are open in $F$, and $e_s \in U$
implies $c \in U$ and $t_s \in U$.

## Description

The tips form an open copy of $F$, and each edge point lies in the closure of the centre and of its
tip, which gives a contraction of the whole space. The space is a [P-space](p-space.md) whose compact
subsets are [finite](anticompact.md), it is [contractible](contractible.md) and has the
[fixed-point property](fixed-point-property.md), but it is [not locally connected](locally-connected.md)
and fails the [countable chain condition](countable-chain-condition.md).
