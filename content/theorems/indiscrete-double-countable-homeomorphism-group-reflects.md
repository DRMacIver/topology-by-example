---
name: "Indiscrete double with countably many homeomorphisms forces finiteness"
kind: transfer
operator: indiscrete-double
clauses:
  - [~result.countable-homeomorphism-group, arg1.finite]
status: lean
lean: TopologyByExample.IndiscreteHomeo.finite_of_countable_double
lean_proof: "fun h0 ↦ let _ := h0; TopologyByExample.IndiscreteHomeo.finite_of_countable_double"
---
## Statement

If the [indiscrete double](../operators/indiscrete-double.md) $X\times I_2$ has a [countable homeomorphism group](../properties/countable-homeomorphism-group.md), then $X$ is [finite](../properties/finite.md). Hence the double has a countable, or finite, homeomorphism group exactly when $X$ is finite.

## Proof

For each set $A\subseteq X$, interchanging the two points over every $x\in A$ and fixing all other points preserves every open set. If $X$ is infinite this gives uncountably many homeomorphisms. Conversely the double of a finite space is finite. $\blacksquare$
