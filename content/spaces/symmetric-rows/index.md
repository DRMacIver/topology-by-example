---
name: Symmetric rows
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SymmetricRows.Space
  module: TopologyByExample.Spaces.General.Bundle12
forms:
  subject: the space of symmetric rows
---
## Definition

For each $i\in\mathbb N$ take a row of points $b_{i,k}$, $k\in\mathbb N$,
with an origin $a_i$. Add a point $c_f$ for each function
$f:\mathbb N\to\mathbb N\times\mathbb N$.

At level $n$, join two points by an undirected edge in the following cases.

* Join $a_i$ to $b_{i,k}$ if $k\ge n$.
* Join $b_{i,k}$ to $c_f$ if $f(i)=(k,l)$ with $l\ge n$.

A set $U$ is open if each $x\in U$ has some level at which all its
neighbours belong to $U$. Since the edges decrease with the level,
this gives a topology.

## Description

In this [symmetrizable](symmetrizable.md) space, open neighbourhoods of
the respective origins always have a [common point](results/common-point.md).
The rows yield a [countable open cover with no point-finite open refinement](countably-metacompact.md).
