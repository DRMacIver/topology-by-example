---
name: Incidence space with open branches
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.IncidenceBranches.Space
  module: TopologyByExample.Spaces.IncidenceBranches
forms:
  subject: the incidence space with open branches
---
## Definition

For each $i\in\mathbb N$ take a branch consisting of the pairs
$(i,F)$ where $F\subseteq\mathbb N$ is finite. Order each branch
by inclusion of the second coordinate. Points in distinct branches
are incomparable.

For each nonempty finite $S\subseteq\mathbb N$ add a minimal point
$p_S$ with
$$
p_S<(i,F)\quad\Longleftrightarrow\quad i\in S\text{ and }S\subseteq F.
$$
Give this partial order the [Alexandrov topology](../../properties/alexandrov.md)
of upper sets.

## Description

This version of the [finite incidence construction](../finite-incidence/index.md)
uses countably many branches in place of vertices. The resulting
[countable](countable.md)
[$T_0$](t0.md) space has a [point-finite base](point-finite-base.md).
Each finite list of branches has a common point in their closures.
In fact the space is [superconnected](superconnected.md).
The branches form a locally finite family, so
[feeble compactness fails](feebly-compact.md).
