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
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle07
references:
  - {source: engelking, locator: "Problem 3.12.20(a), p. 237", note: 'calls this space the Tychonoff plank'}
forms:
  subject: the deleted Tychonoff plank
---
## Definition

Let $[0, \omega_1]$ be the [closed ordinal space](../omega-one-plus-one/index.md), the one-point
compactification of the space $\omega_1$ of countable ordinals, whose added point is written
$\omega_1$; [equivalently](../omega-one-plus-one/results/ordinal-space.md), the set of ordinals up to
and including $\omega_1$ with its order topology. Let
$[0, \omega] = \mathbb{N} \cup \{\omega\}$, in which every natural number is isolated and the
neighbourhoods of $\omega$ are the sets containing $\omega$ and all but finitely many natural
numbers. This is the [ordinal space $\omega + 1$](../countable-successor-ordinal/index.md): in the
order topology of the ordinals up to $\omega$, the point $n$ is the open interval
$\{s : n - 1 < s < n + 1\}$ (or $\{s : s < 1\}$ for $n = 0$), and the sets $\{s : n < s \le \omega\}$
form a neighbourhood base at $\omega$. The [Tychonoff plank](../tychonoff-plank/index.md) is the
product $T = [0, \omega_1] \times [0, \omega]$, and its *corner* is the point $(\omega_1, \omega)$.
The **deleted Tychonoff plank** is the subspace
$$D = T \setminus \{(\omega_1, \omega)\}.$$

For $k \in [0, \omega]$ the *row* of $k$ is the set of points of $D$ with second coordinate $k$.
The *right edge* is $\{\omega_1\} \times \mathbb{N}$ and the *top edge* is
$\omega_1 \times \{\omega\}$, where $\omega_1$ also stands for the set of countable ordinals.

## Description

The deleted plank is an open subspace of the compact Hausdorff space $T$. It is
[weakly locally compact](weakly-locally-compact.md), and like $T$ it is
[totally separated](totally-separated.md) and [scattered](scattered.md). Yet
[it is not normal](results/not-normal.md): the right edge and the top edge are disjoint closed sets
without disjoint neighbourhoods.

Its continuous functions are controlled by those of $\omega_1$, which
[are eventually constant](../omega-one/results/eventually-constant.md). A continuous map from $D$
to a metric space is
[constant along every row beyond some countable ordinal](results/eventually-constant-rows.md), and
so [extends continuously to the whole plank](results/extension.md). In particular every continuous
real function on $D$ is bounded, and $D$ is [pseudocompact](pseudocompact.md). But $D$ is
[not countably paracompact](countably-paracompact.md), hence not countably compact, since
[countably compact spaces are countably paracompact](../../theorems/countably-compact-implies-countably-paracompact.md).
So the deleted plank is pseudocompact without being countably compact.

The set $\omega_1 \times \{0\}$ is an open subspace of $D$ homeomorphic to $\omega_1$, so $D$ has
[uncountably many disjoint nonempty open sets](countable-chain-condition.md). It is
[not sequential](sequential.md), for the same reason as
[$[0, \omega_1]$](../omega-one-plus-one/sequential.md): the countable ordinals in the row of $0$ form
a sequentially closed set that is not closed.
