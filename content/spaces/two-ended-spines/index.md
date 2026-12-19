---
name: Two-ended cofinite spines
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.TwoEndedSpines.Space
  module: TopologyByExample.Spaces.TwoEndedSpines
forms:
  subject: the space of two-ended cofinite spines
---
## Definition

For each $x\in\mathbb R$ take a spine with a private end $e_x$
and layers $L_{x,n}$ indexed by $n\in\mathbb Z$. Each layer
consists of disjoint fibres
$$
F_{x,n,k}=\{(x,n,k,t):t\in\mathbb R\},\qquad k\in\mathbb N.
$$
Distinguish the fibre $F_{x,n,0}$ in each layer. Add a common end
$P=\{p_t:t\in\mathbb R\}$ to the space. The spines are pairwise
disjoint and disjoint from $P$.

A set $U$ is open exactly when it satisfies the following rules.

* Each of $P$ and the fibres $F_{x,n,k}$ is either contained in
  $U$ or disjoint from it.
* If $U$ meets $P$, then for each $x$ it contains all the layers
  $L_{x,n}$ for sufficiently large $n$, with the bound depending on $x$.
* If $e_x\in U$, then $U$ contains $L_{x,n}$ for all sufficiently
  negative $n$.
* If $U$ meets $L_{x,n}$, it contains all but finitely many fibres
  of that layer. If it meets $F_{x,n,0}$, it also contains all but
  finitely many fibres of $L_{x,n+1}$.

## Description

The private ends form a [closed discrete set of size continuum](closed-discrete-continuum.md).
The distinguished fibre of each layer ties the values of a
[continuous real function](results/constant.md) to those on the next
layer, forcing the function to be constant. The space is both
[pseudocompact](pseudocompact.md) and [paracompact](paracompact.md).
