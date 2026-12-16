---
name: Convergent rows
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ConvergentRows.Point
  module: TopologyByExample.Spaces.General.Bundle06
forms:
  subject: the space of convergent rows
---
## Definition

In row $i\in\mathbb N$ put cells $a_{ij}$ for $j\in\mathbb N$ and a tip $b_i$.
A basic neighbourhood of a point $x$ with parameter $n\in\mathbb N$ contains
$x$ and all the cells in rows $k\ge n$. If $x=b_i$, include also the tips
$b_k$ for $k\ge n$ and the cells $a_{ij}$ for $j\ge n$. These are all
the points in the neighbourhood.

## Description

Each row converges to its tip. The [compact sets](compact.md) are exactly
the sets containing the tip of every row in which they contain infinitely
many cells. This makes the space [coherent](coherent.md), although it is
[not locally compact](locally-compact.md).
