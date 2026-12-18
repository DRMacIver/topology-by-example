---
name: Descending comb
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.DescendingComb
  module: TopologyByExample.Spaces.DescendingComb
forms:
  subject: the descending comb
---
## Definition

Take a descending chain $s_0>s_1>s_2>\cdots$ and attach two maximal
points $a_n,b_n$ immediately above each $s_n$. More precisely, the
points above or equal to $s_n$ form the set
$$
C_n=\{s_k,a_k,b_k:0\le k\le n\}.
$$
Each leaf $a_n$ or $b_n$ has only itself above or equal to it.
Give this partially ordered set the topology of all upper sets.

## Description

Each point has a [finite least neighbourhood](locally-finite.md).
The two leaves at each level make these neighbourhoods
[regular open](semiregular.md). All open sets meeting the chain
contain $s_0$, yet no finite collection of the sets $C_n$ covers
the chain. This prevents a [point-finite refinement](countably-metacompact.md)
of the cover by these sets.
