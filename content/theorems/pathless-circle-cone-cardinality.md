---
name: Pathless circle cones over nonempty spaces of size at most continuum have cardinality continuum
kind: transfer
operator: pathless-circle-cone
clauses:
  - [~arg1.cardinality-at-most-c, result.cardinality-c]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.PathlessCircleCone.card_eq_continuum
lean_proof: TopologyByExample.PathlessCircleCone.card_eq_continuum
---
## Statement

If $X$ is nonempty and has [cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md), then the [pathless circle cone](../operators/pathless-circle-cone.md) $C_P(X)$ has [cardinality $\mathfrak{c}$](../properties/cardinality-c.md).

## Proof

Because $C_P(X)$ is a quotient of $X \times P$ and $|P| = \mathfrak{c}$, we have $|C_P(X)| \le |X| \cdot \mathfrak{c} \le \mathfrak{c}$. Conversely, for any $x_0 \in X$, the fibre $\{x_0\} \times P$ maps injectively into $C_P(X)$ (the height map separates its points), giving $|C_P(X)| \ge |P| = \mathfrak{c}$. $\blacksquare$
