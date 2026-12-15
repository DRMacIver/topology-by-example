---
name: Noetherian space of partial selectors
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SelectorTopology.Point
  module: TopologyByExample.Spaces.SelectorTopology
forms:
  subject: the Noetherian space of partial selectors
---
## Definition

Take the array $\mathbb N\times\mathbb N$ and distinguish $p=(0,0)$.
A *partial selector* is a subset avoiding $p$ and meeting each row
$\{n\}\times\mathbb N$ in at most one point. Fix a
[maximal family](results/maximal.md) $\mathcal B$ of partial selectors
in which distinct members have finite intersection.

Declare the empty set open. A nonempty set $U$ is open if its complement
is covered by finitely many members of $\mathcal B$ and, for each
$B\in\mathcal B$ meeting $U$, the set $B\setminus U$ is finite.
The whole space meets these requirements. For a nonempty intersection
of two open sets, combine the two finite covers of their complements.
Each block meeting the intersection loses only finitely many points
from each set. For a nonempty union, any one nonempty member supplies
the finite cover, and a block meeting the union meets some member.

## Description

Every nonempty open set contains $p$. Each positive row converges to
$p$, yet no set converging there meets infinitely many positive rows.
Thus this [countable](countable.md) [Noetherian](noetherian.md) space
[fails $\alpha_4$](alpha-4.md).
