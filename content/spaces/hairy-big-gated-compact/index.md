---
name: Compact hairy extension of the large gated continuum
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.HairyGatedCompact.BigSpace
  module: TopologyByExample.Spaces.HairyGatedCompact
forms:
  subject: the compact hairy extension of the large gated continuum
---
## Definition

Let $G_{\mathrm{big}}$ be the [large gated continuum](../large-gated-continuum/index.md) with a
fixed basepoint $g_0 \in G_{\mathrm{big}}$. Equip $G_{\mathrm{big}} \times G_{\mathrm{big}}$
with the hairy topology: each punctured fibre $\{y\} \times (G_{\mathrm{big}} \setminus \{g_0\})$
is open with the subspace topology from $G_{\mathrm{big}}$, while a basic neighbourhood of
$(y, g_0)$ consists of $\{y\} \times O$ for an open $O \ni g_0$ together with all full fibres
$\{z\} \times G_{\mathrm{big}}$ for $z \in W \setminus \{y\}$ with $W \ni y$ open.

## Description

This is a compact, connected, locally connected, sequentially discrete Hausdorff space of
cardinality strictly greater than $2^{\mathfrak{c}}$ that fails the countable chain condition and
contains a copy of $\beta\mathbb{N}$.
