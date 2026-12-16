---
name: Thin bridge tree on the rim of a punctured fan
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ThinRim.Thin
  module: TopologyByExample.Spaces.ThinRim
forms:
  subject: the thin bridge tree on the rim of a punctured fan
---
## Definition

Let $Z$ be the [punctured Knaster–Kuratowski fan](../punctured-knaster-kuratowski-fan/index.md).
Its **rim** $R$ consists of the points at height zero, one for each
endpoint of a deleted Cantor interval.

Form the [ultrafilter bridge tree](../bridge-tree-point/index.md) with
starting space $Z$. Write $a_n$ for the apexes of the tree, $H$ for
the bridge and $h_w$ for the attachment at $w$. Fix a countable dense
subset $D$ of $H$. Start with $R$ and all the apexes. Whenever $w$
has been selected, select the points of $h_w[D]$. Let $P$ consist of
all points selected in finitely many steps.

Retain the union $Y$ of the bridges at these points and the entire
starting space, with the subspace topology from the full tree.
$$
Y=\bigcup_{w\in P}h_w[H],\qquad X=Z\cup Y.
$$

## Description

The open subspace $Z\setminus R$ makes $X$ a space of
[second category](second-category.md). Every nonempty clopen subset
meets $Y$, a fact used to prove [biconnectedness](biconnected.md).
There is [no dispersion point](has-dispersion-point.md).
