---
name: 'Stone–Čech compactification of $\mathbb{N}$ with cofinite arcs between all pairs'
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BetaNCofiniteArcs
  module: TopologyByExample.Spaces.StoneCechNaturalsCofiniteArcs
forms:
  subject: 'the Stone–Čech compactification of $\mathbb{N}$ with cofinite arcs between all pairs'
---
## Definition

Let $\beta\mathbb{N}$ be the [Stone–Čech compactification of the natural numbers](../stone-cech-naturals/index.md), and for each unordered pair $\{x, y\}$ of distinct points of $\beta\mathbb{N}$ let $I_{\{x, y\}}$ be a copy of the open unit interval $(0, 1)$, pairwise disjoint and disjoint from $\beta\mathbb{N}$. Let $X$ be the disjoint union of $\beta\mathbb{N}$ and all sets $I_{\{x, y\}}$. A subset $U \subseteq X$ is open if and only if:

1. $U \cap \beta\mathbb{N}$ is open in $\beta\mathbb{N}$;
2. for every unordered pair $\{x, y\}$ of distinct points of $\beta\mathbb{N}$, the intersection $U \cap I_{\{x, y\}}$ is either empty or has finite complement in $I_{\{x, y\}}$;
3. whenever $x \in U \cap \beta\mathbb{N}$ and $y \in \beta\mathbb{N} \setminus \{x\}$, the entire set $I_{\{x, y\}}$ is contained in $U$.

These conditions are preserved by arbitrary unions and finite intersections and hold for $\emptyset$ and $X$, so they define a topology on $X$. For an open subset $V \subseteq \beta\mathbb{N}$, write
$$B_V = V \cup \bigcup \{I_{\{x, y\}} : x \in V \text{ or } y \in V\}.$$

## Description

The space $X$ is [compact](compact.md), has a [compact open basis](compact-open-basis.md), is [T₀](t0.md) and [not T₁](t1.md), and is an [F-space](f-space.md) because every continuous real-valued function on $X$ is constant. It is [injectively path connected](injectively-path-connected.md) and [locally injectively path connected](locally-injectively-path-connected.md), hence [path connected](../../theorems/injectively-path-connected-implies-path-connected.md), [connected](../../theorems/path-connected-implies-connected.md), and [locally path connected](../../theorems/locally-injectively-path-connected-implies-locally-path-connected.md). At the same time it [contains a copy of $\beta\mathbb{N}$](contains-beta-nat.md), so it is [not radial](../../theorems/contains-beta-nat-implies-not-radial.md) and [not countably tight](../../theorems/contains-beta-nat-implies-not-countable-tightness.md).
