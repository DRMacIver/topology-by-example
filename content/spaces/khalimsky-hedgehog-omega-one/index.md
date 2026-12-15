---
name: 'Khalimsky hedgehog $H_{\omega_1}$'
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.KhalimskyHedgehogOmegaOne
  module: TopologyByExample.Spaces.KhalimskyHedgehogOmegaOne
forms:
  subject: 'the Khalimsky hedgehog $H_{\omega_1}$'
---
## Definition

Let $I$ be a set of cardinality $\aleph_1$, and let $H_{\omega_1} = \{c\} \cup (I \times \mathbb{N})$ be the disjoint union of a point $c$ and $\aleph_1$ rays $S_i = \{i\} \times \mathbb{N}$ ($i \in I$). A subset $U \subseteq H_{\omega_1}$ is open if:

1. for every $i \in I$ and every even $n \in \mathbb{N}$, if $(i, n) \in U$ then $(i, n + 1) \in U$ and, when $n \ge 2$, $(i, n - 1) \in U$;
2. if $c \in U$, then for every $i \in I$ there exists $N_i \in \mathbb{N}$ such that $(i, n) \in U$ for all $n \ge N_i$.

This family contains $\emptyset$ and $H_{\omega_1}$ and is closed under arbitrary unions and finite intersections (taking $\max(N_i, N_i')$ for intersections), so it defines a topology. On each ray $S_i$, every odd point $(i, 2k + 1)$ has smallest open neighbourhood $M(i, 2k + 1) = \{(i, 2k + 1)\}$, the point $(i, 0)$ has smallest open neighbourhood $M(i, 0) = \{(i, 0), (i, 1)\}$, and each positive even point $(i, 2k + 2)$ has smallest open neighbourhood $M(i, 2k + 2) = \{(i, 2k + 1), (i, 2k + 2), (i, 2k + 3)\}$. For any function $g : I \to \mathbb{N}$, the set $N_g = \{c\} \cup \{(i, n) : n \ge 2 g(i) + 1\}$ is open, and these sets form a neighbourhood base at $c$.

## Description

The Khalimsky hedgehog $H_{\omega_1}$ is [T₀](t0.md), [not T₁](t1.md), [strongly connected](strongly-connected.md) and [hereditarily paracompact](hereditarily-paracompact.md), while it is [not Lindelöf](lindelof.md) and fails the [countable chain condition](countable-chain-condition.md).
