---
name: Countable space with two dense sets declared open
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "by nontrivial_of_literal (TopologyByExample.TwinCantor.countable_not_regularSpace)"}
lean:
  type: TopologyByExample.TwinCantor.CountableSpace
  module: TopologyByExample.Spaces.TwinCantor
forms:
  subject: the countable space with two dense sets declared open
---
## Definition

Let $Q\subseteq\{0,1\}^{\mathbb N}$ consist of the sequences that are eventually
constant or eventually equal to $n\mapsto n\bmod 2$, with the subspace topology of the product. For
$i\in\{0,1\}$ let $D_i$ be the set of sequences that are eventually equal to $i$.
The points are those of $Q$, and the topology is the coarsest one that contains the
topology of $Q$ and in which $D_0$ and $D_1$ are open.

The sets $D_0$, $D_1$ and $R=Q\setminus(D_0\cup D_1)$ are disjoint. Each is dense in $Q$, since
every finite binary sequence extends to an element of each of them.
A point of $R$ has the same neighbourhoods as in $Q$. A point of $D_i$ has a
neighbourhood base of sets $U\cap D_i$ with $U$ open in $Q$.

## Description

The space is [countable](countable.md), [second countable](second-countable.md) and
[totally separated](totally-separated.md). It is [semiregular](semiregular.md) but
[not regular](regular.md). It is also [metacompact](metacompact.md), and it is
[a countable union of nowhere dense sets](second-category.md).
