---
name: The tree with chain deletions
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.ChainDeletion.nontrivial}
lean:
  type: TopologyByExample.ChainDeletion.Space
  module: TopologyByExample.Spaces.ChainDiagonal
forms:
  subject: the tree with chain deletions
---
## Definition

Use the tree $T$ from
[Todorčević's Corson compactum](../todorcevic-corson-compact/index.md).
A node is the graph of a real-valued function on a bounded-above
well-ordered subset of $\mathbb R$. An extension may add new arguments
only above all the existing arguments.

Make the nodes isolated and add a point $\infty$. A basic neighbourhood
of $\infty$ is the complement in $T\cup\{\infty\}$ of a finite union of
chains of $T$.

## Description

Every chain is countable. Indeed the union of its domains is a
well-ordered set of reals and hence countable. The domains are initial
segments of this union, and the functions agree where both are defined.
Thus open neighbourhoods of $\infty$ have countable complements, giving
a [winning strategy in the Rothberger game](strategically-rothberger.md).

An [antichain selection](strongly-frechet-urysohn.md) gives convergence
to $\infty$. In the other direction, a single chain can obstruct all
the members of a proposed [countable network modulo compact sets](lindelof-sigma.md)
at a suitable node.
