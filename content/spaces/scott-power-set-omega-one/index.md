---
name: "Scott topology on the power set of ω₁"
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ScottPowerSetOmegaOne
  module: TopologyByExample.Spaces.ScottPowerSetOmegaOne
forms:
  subject: 'the Scott topology on the power set of $\omega_1$'
---
## Definition

The power set $\mathcal{P}(\omega_1)$ of the set of countable ordinals, ordered by inclusion and equipped with its [Scott topology](../../glossary/scott-topology.md). A set $U$ is open exactly when every member $A \in U$ contains a finite set $F$ such that every superset of $F$ lies in $U$; the sets $\uparrow F = \{A : F \subseteq A\}$ for finite $F \subseteq \omega_1$ form a base.

## Description

This is the analogue for $\omega_1$ of the [Scott topology on the power set of ℕ](../power-nat-scott/index.md). Each basic set $\uparrow F$ is the principal upper set of the point $F$, so the space is a [$B$-space](b-space.md); it is also a [$d$-space](d-space.md). Every open set containing $\varnothing$ is the whole space, so the space is [compact](compact.md). Every non-empty open set contains the point $\omega_1$ itself, so any two non-empty open sets meet and the space is [connected](connected.md). It is [$T_0$](t0.md), as the specialisation order is inclusion, but it is [not $T_1$](t1.md), as $\varnothing$ lies in the closure of $\{\omega_1\}$ but is a different point.

The finite subsets of $\omega_1$ have the whole set $\omega_1$ in their closure, but the space is [not radial](radial.md): suppose a well-ordered family of finite sets converged to $\omega_1$. Then each countable ordinal $\xi$ belongs to every member of the family beyond some index $\beta(\xi)$, so the sets $G_t = \{\xi : \beta(\xi) \le t\}$ are finite, increase with $t$, and together exhaust $\omega_1$. For each $n$, the union of the sets $G_t$ with at most $n$ elements again has at most $n$ elements, being a union of a chain; so $\omega_1$ would be a countable union of finite sets, which is absurd.
