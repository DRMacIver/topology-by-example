---
name: Hereditary properties reflect from a pathless circle cone to its base
kind: transfer
operator: pathless-circle-cone
clauses:
  - [~result.completely-normal, arg1.completely-normal]
  - [~result.first-countable, arg1.first-countable]
  - [~result.frechet-urysohn, arg1.frechet-urysohn]
  - [~result.countable-tightness, arg1.countable-tightness]
status: lean
lean: TopologyByExample.PathlessCircleCone.inherited
lean_proof: "⟨TopologyByExample.PathlessCircleCone.inherited.1, TopologyByExample.PathlessCircleCone.inherited.2.1, TopologyByExample.PathlessCircleCone.inherited.2.2.1, TopologyByExample.PathlessCircleCone.inherited.2.2.2.2⟩"
---
## Statement

If the [pathless circle cone](../operators/pathless-circle-cone.md) $C_P(X)$ is [completely normal](../properties/completely-normal.md), [first countable](../properties/first-countable.md), [Fréchet–Urysohn](../properties/frechet-urysohn.md), or has [countable tightness](../properties/countable-tightness.md), then $X$ has the corresponding property.

## Proof

For a fixed $p_1 \in P \setminus \{p_0\}$, the map $x \mapsto (x, p_1)$ embeds $X$ as a closed subspace of $C_P(X)$, and each of the listed properties is hereditary. $\blacksquare$
