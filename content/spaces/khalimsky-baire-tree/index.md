---
name: 'Khalimsky Baire tree $T_B$'
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.KhalimskyBaireTree
  module: TopologyByExample.Spaces.KhalimskyBaireTree
forms:
  subject: 'the Khalimsky Baire tree $T_B$'
---
## Definition

Let $\mathbb{T} = \mathbb{N}^{<\omega}$ be the set of finite sequences of natural numbers and $B = \mathbb{N}^\mathbb{N}$ the set of infinite sequences of natural numbers. Form a graph $G$ whose vertices are the nodes $t \in \mathbb{T}$ and comb vertices $c_{t, k}$ ($t \in \mathbb{T}$, $k \in \mathbb{N}$), with three kinds of edges: stem edges joining $t$ to $c_{t, 0}$, step edges joining $c_{t, k}$ to $c_{t, k + 1}$, and child edges joining $c_{t, k}$ to $t^\frown k$. Thus $G$ is a tree in which every vertex has degree at most $3$.

For $s \in \mathbb{T}$, the *cone* $\mathrm{cone}(s)$ consists of all nodes $t$ extending $s$, all comb vertices $c_{t, k}$ with $t$ extending $s$, and all edges whose endpoints both lie in $\mathrm{cone}(s)$ (equivalently, all stem, step, and child edges indexed by some $t$ extending $s$). The *cylinder* $[s] \subseteq B$ consists of all $x \in B$ with initial segment $x \restriction |s| = s$.

The underlying set of $T_B$ is the disjoint union of the vertices of $G$, the edges of $G$ (as points), and the branches $B$. Write $N_s = \mathrm{cone}(s) \cup [s]$. A subset $U \subseteq T_B$ is open if:

1. whenever an edge $e$ belongs to $U$, both endpoints of $e$ belong to $U$;
2. whenever a branch $x \in B$ belongs to $U$, there exists $n \in \mathbb{N}$ such that $N_{x \restriction n} \subseteq U$.

This family contains $\emptyset$ and $T_B$ and is closed under arbitrary unions and finite intersections (for intersections at a branch $x$, take the larger of the two prefix lengths, since $N_{x \restriction m} \subseteq N_{x \restriction n}$ for $m \ge n$), so it defines a topology. Each vertex $v$ is an open singleton $\{v\}$, each edge $e$ has smallest open neighbourhood $M(e) = \{e, u, v\}$ (where $u, v$ are the endpoints of $e$), and each $N_s$ ($s \in \mathbb{T}$) is open.

## Description

The Khalimsky Baire tree $T_B$ is [T₀](t0.md), [not T₁](t1.md), [strongly connected](strongly-connected.md) and [strongly paracompact](strongly-paracompact.md), while it is [not Menger](menger.md).
