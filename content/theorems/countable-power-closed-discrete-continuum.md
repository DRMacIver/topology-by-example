---
name: Countable powers with a closed point preserve closed discrete subsets of cardinality $\mathfrak{c}$
kind: transfer
operator: countable-power
clauses:
  - [~arg1.closed-discrete-continuum, ~arg1.has-closed-point, result.closed-discrete-continuum]
status: lean
lean: TopologyByExample.GapTransfers.closedDiscreteContinuum_power
lean_proof: "fun h1 h2 ↦ (let _ := h2; TopologyByExample.GapTransfers.closedDiscreteContinuum_power h1)"
---
## Statement

If $X$ [has a closed point](../properties/has-closed-point.md) and [contains a closed discrete subset of cardinality $\mathfrak{c}$](../properties/closed-discrete-continuum.md), then so does its [countable power](../operators/countable-power.md) $X^{\mathbb{N}}$.

## Proof

Fixing a closed point $x_0 \in X$, the map sending $x$ to the sequence $(x, x_0, x_0, \dots)$ is a closed embedding of $X$ into $X^{\mathbb{N}}$. $\blacksquare$
