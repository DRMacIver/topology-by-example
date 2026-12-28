---
name: 'Maximal increasing ladders on $\omega_1$'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: '⟨TopologyByExample.LadderSystems.Data.Space.node ⊥⟩'}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.StationaryLadders.nontrivial}
lean:
  type: TopologyByExample.StationaryLadders.Ground
  module: TopologyByExample.Spaces.StationaryLadders
forms:
  subject: the maximal increasing ladder space
---
## Definition

Use the countable ordinals as the nodes of a
[ladder system](../../families/ladder-systems/index.md).
Choose a family $\mathcal A$ of strictly increasing sequences
$s:\mathbb N\to\omega_1$ with pairwise almost disjoint ranges,
maximal among such families. This is possible by Zorn's lemma,
since any two members of the union of a chain already occur in
one family of the chain. Every infinite set of nodes meets some
ladder infinitely often. Otherwise an increasing sequence from
that set could be added to $\mathcal A$.

The nodes are isolated. For each $s\in\mathcal A$ add a point $p_s$
with basic neighbourhoods $\{p_s\}\cup\{s(n):n\ge k\}$ for
$k\in\mathbb N$. Two such neighbourhoods at the same point intersect
in the one with larger threshold. At different points their
intersection consists of isolated nodes.

## Description

The space is [locally compact](locally-compact.md),
[Hausdorff](t2.md) and [countably pracompact](countably-pracompact.md).
A colouring of the ladder suprema by stationary sets
[prevents countable metacompactness](countably-metacompact.md),
even though the [second Cantor–Bendixson derivative is empty](finite-cantor-bendixson-rank.md).
It is one of the [maximal ladder systems on uncountably many nodes](../ladder-system-maximal/index.md),
with every ladder strictly increasing.
