---
name: Compact levels of ordered supports
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.OrderedSupports.Space
  module: TopologyByExample.Spaces.CompactSupports
forms:
  subject: the space of compact levels of ordered supports
---
## Definition

Fix a well-order $\prec$ of $\mathbb R$ and assign a distinct infinite
binary sequence to each real number. For each $n\in\mathbb N$ let
$K_n$ consist of all subsets $M$ of $\mathbb R$ satisfying two conditions.

* If $i,j\in M$ and $i<j$, then $i\prec j$.
* The binary sequences of any two members of $M$ agree on their first
  $n$ terms.

Identify these sets with their characteristic functions in
$\{0,1\}^{\mathbb R}$ and give $K_n$ the subspace topology.
Take disjoint open copies of the $K_n$, writing $(n,M)$ for a point
of the $n$th copy. Adjoin a centre $x_i$ for each $i\in\mathbb R$,
with basic neighbourhoods
$$
B(i,k)=\{x_i\}\cup\{(n,M):n\ge k,\ i\in M\},\qquad k\in\mathbb N.
$$
These sets decrease with $k$ and meet each level in an open set,
so they give a topology together with the open sets of the levels.

## Description

Every centre has a [compact clopen neighbourhood](locally-relatively-compact.md).
The countability of each support $M$ gives
[point-countable refinements](meta-lindelof.md). Increasing the
thresholds $k$ gives [submetacompactness](submetacompact.md), but
a cover separating the centres has
[no point-finite open refinement](metacompact.md).
