---
name: Hart's modified cocountable topology
aliases: [KP Hart's non-sequentially discrete modified cocountable topology]
cross_ids:
  pi-base: S000183
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.HartModifiedCocountable
  module: TopologyByExample.Spaces.HartModifiedProperties
references:
  - {source: pi-base, locator: S000183}
  - {source: hart-2023-modified-cocountable, locator: "Answer of 18 August 2023", note: "The continuum-sized representative follows S000183."}
forms:
  subject: Hart's modified cocountable topology
---
## Definition

Let $Y$ be the real line $\mathbb{R}$ with the cocountable topology, and let $Z = \mathbb{N} \cup \{\infty\}$ be a convergent sequence with its limit (the one-point compactification of the discrete space $\mathbb{N}$, where points of $\mathbb{N}$ are isolated and neighbourhoods of $\infty$ are cofinite subsets containing $\infty$). On the disjoint union $X = Y \sqcup Z$, declare a subset $U \subseteq X$ to be open if $U = \emptyset$, or if $X \setminus U$ is countable and $U \cap Z$ is open in $Z$. Thus the nonempty open sets are precisely those of the form $(Y \setminus C) \cup V$, where $C \subseteq Y$ is countable and $V$ is open in $Z$.

This defines a topology on $X$: $\emptyset$ and $X$ are open, and both the countable-complement condition and openness of $U \cap Z$ in $Z$ are preserved by arbitrary unions and finite intersections.

## Description

Hart's modified cocountable topology is a [hyperconnected](hyperconnected.md), [T₁](t1.md), [Lindelöf](lindelof.md) space of [cardinality continuum](cardinality-c.md). The inclusions identify $Y$ with an [open subspace](results/open-cocountable-part.md) and $Z$ with a [closed subspace](results/closed-sequence.md).

The space is [not separable](separable.md), [not first countable](first-countable.md) and [not biconnected](biconnected.md). Every [compact subset is countable](results/compact-subsets.md), and [every path is constant](totally-path-disconnected.md). It is of [second category](second-category.md) yet [not countably metacompact](countably-metacompact.md), [not weakly locally compact](weakly-locally-compact.md) and [not σ-compact](sigma-compact.md).
