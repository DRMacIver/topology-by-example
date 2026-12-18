---
name: Compact hairy extension of the gated continuum
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.HairyGatedCompact.Space
  module: TopologyByExample.Spaces.HairyGatedCompact
forms:
  subject: the compact hairy extension of the gated continuum
---
## Definition

Let $G$ be the [gated continuum](../gated-continuum/index.md) with a fixed basepoint $g_0 \in G$.
Equip $G \times G$ with the hairy topology: each punctured fibre $\{y\} \times (G \setminus \{g_0\})$
is open with the subspace topology inherited from $G$, while a basic neighbourhood of a base point
$(y, g_0)$ consists of $\{y\} \times O$ for an open neighbourhood $O \ni g_0$ together with all
full fibres $\{z\} \times G$ as $z$ ranges over $W \setminus \{y\}$ for an open neighbourhood
$W \ni y$ in $G$.

## Description

A single hairy extension produces a compact, connected, locally connected, sequentially discrete
Hausdorff space of cardinality $2^{\mathfrak{c}}$ that fails the countable chain condition and
contains a copy of $\beta\mathbb{N}$.
