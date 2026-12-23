---
name: "Comb of copies of a countable connected space"
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RoyComb
  module: TopologyByExample.Spaces.Bouquets
forms:
  subject: "the comb of copies of a countable connected space"
---
## Definition

Let $X$ be the [space of dyadic step functions with values in Roy's lattice without its lowest line](../dyadic-steps-roy-lattice-upper/index.md). It is a countable connected space that is locally connected, Urysohn and semiregular. Let $b\in X$ be the constant function whose value is the ideal point of Roy's lattice.

Attach a copy of $X$ to each point of $X$. The underlying set is $Y=X\times X$, and a set $U\subseteq Y$ is open if and only if both of the following conditions hold.

* The set $\{x\in X:(x,b)\in U\}$ is open in $X$.
* For each $x\in X$ the set $\{y\in X:(x,y)\in U\}$ is open in $X$.

These conditions are preserved by arbitrary unions and finite intersections. The *base* is the set $X\times\{b\}$, and the *tooth* over $x$ is the set $\{x\}\times X$. The base and the teeth are copies of $X$.

## Description

The space is [countable](countable.md), [connected](connected.md) and [locally connected](locally-connected.md). It is [Urysohn](urysohn.md) and [semiregular](semiregular.md). It is [sequential](sequential.md), but [not Fréchet–Urysohn](frechet-urysohn.md). The point $(b,b)$ is in the closure of the set of all points that lie neither in the base nor in the tooth over $b$, but no sequence in this set converges to $(b,b)$.
