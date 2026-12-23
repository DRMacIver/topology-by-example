---
name: "Countable bouquet of copies of a countable connected space"
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RoyBouquet
  module: TopologyByExample.Spaces.Bouquets
forms:
  subject: "the countable bouquet of copies of a countable connected space"
---
## Definition

Let $X$ be the [space of dyadic step functions with values in Roy's lattice without its lowest line](../dyadic-steps-roy-lattice-upper/index.md). It is a countable connected space that is locally connected, Urysohn and semiregular. Let $b\in X$ be the constant function whose value is the ideal point of Roy's lattice.

Take countably many copies of $X$ and identify their points $b$ with one point $p$. Let $Y$ be the resulting set, and for $n\in\mathbb N$ let $c_n\colon X\to Y$ be the inclusion of the $n$-th copy, so that $c_n(b)=p$.

Give $Y$ the quotient topology. So a set $U\subseteq Y$ is open if and only if $c_n^{-1}(U)$ is open in $X$ for every $n$.

## Description

The space is [countable](countable.md), [connected](connected.md) and [locally connected](locally-connected.md). It is [Urysohn](urysohn.md) and [semiregular](semiregular.md). It is [Fréchet–Urysohn](frechet-urysohn.md), but [not first countable](first-countable.md) at $p$.
