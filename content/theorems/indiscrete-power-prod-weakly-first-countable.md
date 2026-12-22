---
name: Power-of-continuum indiscrete product of a sequential space of size at most $2^{\mathfrak{c}}$ is weakly first countable
kind: transfer
operator: indiscrete-power-prod
clauses:
  - [~arg1.sequential, ~arg1.cardinality-at-most-2-to-c, result.weakly-first-countable]
status: lean
lean: TopologyByExample.IndiscretePowerProd.weak_of_sequential
lean_proof: "fun h1 h2 ↦ let _ := h1; TopologyByExample.IndiscretePowerProd.weak_of_sequential h2"
---
## Statement

If $X$ is [sequential](../properties/sequential.md) and has
[cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md), then
its [power-of-continuum indiscrete product](../operators/indiscrete-power-prod.md)
$X \times I_{2^{\mathfrak{c}}}$ is
[weakly first countable](../properties/weakly-first-countable.md).

## Proof

Since $|X| \le 2^{\mathfrak{c}}$, the set of sequences $X^{\mathbb{N}}$ has cardinality
at most $(2^{\mathfrak{c}})^{\aleph_0} = 2^{\mathfrak{c} \cdot \aleph_0} = 2^{\mathfrak{c}} = |I_{2^{\mathfrak{c}}}|$.
The same surjection-indexed weak base as for the
[continuum indiscrete product](indiscrete-continuum-prod-weakly-first-countable.md)
witnesses weak first countability of $X \times I_{2^{\mathfrak{c}}}$. $\blacksquare$
