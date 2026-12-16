---
name: Rudin's cyclic monotonically normal space
aliases: []
construction: base
lean:
  type: TopologyByExample.RudinTree
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle11
forms:
  subject: Rudin's cyclic monotonically normal space
---
## Definition

The points are the branches of the full ternary tree, that is the sequences $y\colon\mathbb N\to\{0,1,2\}$,
together with the nodes of the tree, the latter taken with a discrete set of copies each (a node
of height $m$ is recorded as a pair $(w,m)$ with $w$ a branch through it). The nodes are isolated.
For a branch $y$ and $n\in\mathbb N$, the basic neighbourhood $N_n(y)$ consists of $y$, the nodes
on $y$ of height greater than $n$, and, for each $k>n$, the node
$(y{\restriction}k)^\frown(y(k)-1)$ and everything above it, the arithmetic being modulo $3$.

## Description

The space is [T₁](t1.md) and [monotonically normal](monotonically-normal.md): to a branch $y$
and an open set $U$ assign the union of the basic neighbourhoods of $y$ contained in $U$, and to a
node the node itself.
