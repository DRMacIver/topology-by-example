---
name: "Arens bridge tree over Katětov's subspace of βℕ"
construction:
  operator: arens-bridge-tree
  args: [katetov-subspace]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.ArensTree.Tree (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ))"
  module: TopologyByExample.Spaces.KatetovBridgeTree
forms:
  subject: "the Arens bridge tree over Katětov's subspace of βℕ"
---
## Definition

Let $X$ be [Katětov's subspace of $\beta\mathbb N$](../katetov-subspace/index.md). The space is the [Arens bridge tree](../../operators/arens-bridge-tree.md) $T(X)$ over $X$. Its vertices are the points of $X$, one apex $a_i$ for each $i\in\mathbb N$, and new vertices. At every vertex $w$ and for every $i\in\mathbb N$ a copy of a countable space $Z$ with two corners is attached. The right corner of the copy is $a_i$, and its other points are new vertices. The left corners of the copies at $w$ converge to $w$ along a free ultrafilter on $\mathbb N$. Continuous real-valued functions on $Z$ take the [same value at both corners](../../theorems/arens-bridge-tree-dispersion.md).

## Description

The space is [strongly connected](../../theorems/arens-bridge-tree-dispersion.md). Since $X$ is [totally separated](../katetov-subspace/totally-separated.md), the space is [biconnected](../../theorems/arens-bridge-tree-dispersion.md), and the apexes form a [countable dispersion set](../../theorems/arens-bridge-tree-dispersion.md). It has [no dispersion point](../../theorems/arens-bridge-tree-dispersion.md), and it is [meagre](../../theorems/arens-bridge-tree-dispersion.md).

The space is a [Urysohn space](../../theorems/arens-bridge-tree-separation.md), because $X$ is a subspace of the compact Hausdorff space $\beta\mathbb N$. It is [semiregular but not regular](../../theorems/arens-bridge-tree-separation.md).

Since $X$ is [countably metacompact](../katetov-subspace/countably-metacompact.md), [anticompact](../katetov-subspace/anticompact.md) and [countably tight](../katetov-subspace/countable-tightness.md), the space is [countably metacompact and anticompact](../../theorems/arens-bridge-tree-coverings.md), and it is [countably tight](../../theorems/arens-bridge-tree-chains.md). It is neither [countably paracompact](../../theorems/arens-bridge-tree-coverings.md) nor [sequential](../../theorems/arens-bridge-tree-coverings.md). It has [$\mathfrak c$ points](../../theorems/arens-bridge-tree-size.md), because $X$ has [$\mathfrak c$ points](../katetov-subspace/cardinality-c.md). So it is not a [Lindelöf space](../../theorems/arens-bridge-tree-chains.md) and does not satisfy the [countable chain condition](../../theorems/arens-bridge-tree-chains.md).
