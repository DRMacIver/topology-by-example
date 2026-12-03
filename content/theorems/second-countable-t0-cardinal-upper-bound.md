---
name: A cardinal upper bound from a countable base
kind: general
status: lean
lean: TopologyByExample.cardinal_mk_le_continuum_of_secondCountable_t0
concerns:
  spaces: [complete-erdos-space]
  properties: [second-countable, t0]
---
## Statement

Every [second-countable](../properties/second-countable.md)
[T₀](../properties/t0.md) space has cardinality at most $\mathfrak{c}$.

## Proof

Let $\mathcal{B}$ be a countable base for $X$, and associate to each $x \in X$
the set $\{B \in \mathcal{B} : x \in B\}$. Because $X$ is T₀, any two distinct
points are separated by an open set, and hence by a basic open set in
$\mathcal{B}$, so this map $X \to \mathcal{P}(\mathcal{B})$ is injective.
Since $\mathcal{B}$ is countable, $|X| \le |\mathcal{P}(\mathcal{B})| \le 2^{\aleph_0} = \mathfrak{c}$.
$\blacksquare$
