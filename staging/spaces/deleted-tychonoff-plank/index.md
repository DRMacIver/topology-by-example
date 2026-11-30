---
name: "Deleted Tychonoff plank"
aliases: ['$[0, \omega_1] \times [0, \omega] \setminus \{(\omega_1, \omega)\}$']
cross_ids:
  steen-seebach: [87]
  pi-base: S000079
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DeletedTychonoffPlank"
  module: TopologyByExample.Spaces.DeletedTychonoffPlank
references:
  - {source: engelking, locator: "Problem 3.12.20(a), p. 237", note: 'calls this space the Tychonoff plank'}
forms:
  subject: the deleted Tychonoff plank
---
## Definition

Let $[0, \omega_1]$ be the [closed ordinal space](../omega-one-plus-one/index.md), the ordinals up
to and including the first uncountable ordinal $\omega_1$, and let
$[0, \omega] = \mathbb{N} \cup \{\omega\}$ be the
[ordinal space $\omega + 1$](../countable-successor-ordinal/index.md): every natural number is
isolated, and the neighbourhoods of $\omega$ are the sets containing $\omega$ and all but finitely
many natural numbers. The [Tychonoff plank](../tychonoff-plank/index.md) is the product
$T = [0, \omega_1] \times [0, \omega]$, and its *corner* is the point $(\omega_1, \omega)$. The
**deleted Tychonoff plank** is the subspace
$$D = T \setminus \{(\omega_1, \omega)\}.$$

For $k \in [0, \omega]$ the *row* of $k$ is the set of points of $D$ with second coordinate $k$.
The *right edge* is $\{\omega_1\} \times \mathbb{N}$, the part of the row-ends left in $D$, and the
*top edge* is $\omega_1 \times \{\omega\}$, where $\omega_1$ also stands for the set of countable
ordinals.

## Description

The deleted plank is an open subspace of the compact Hausdorff space $T$, so it is
[weakly locally compact](weakly-locally-compact.md), and like $T$ it is
[totally separated](totally-separated.md) and [scattered](scattered.md). Yet
[it is not normal](results/not-normal.md): the right edge and the
top edge are disjoint closed sets without disjoint neighbourhoods.

Its continuous functions are controlled by those of $\omega_1$, which
[are eventually constant](../omega-one/results/eventually-constant.md). Every continuous map from
$D$ to a metric space is [constant along every row beyond some countable ordinal](results/eventually-constant-rows.md),
so every such map [extends continuously to the whole plank](results/extension.md), and every
continuous real function on $D$ is bounded: $D$ is [pseudocompact](pseudocompact.md). But $D$ is
[not countably paracompact](countably-paracompact.md), hence not countably compact, since
[countably compact spaces are countably paracompact](../../theorems/countably-compact-implies-countably-paracompact.md).
So the deleted plank is pseudocompact without being countably compact.

The space also contains $\omega_1$ as the open subspace $\omega_1 \times \{0\}$, and with it
[uncountably many disjoint nonempty open sets](countable-chain-condition.md); and it is
[not sequential](sequential.md), for the same reason as $[0, \omega_1]$.
