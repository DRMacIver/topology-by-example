---
name: "ω-resolvability lifts from the Kolmogorov quotient"
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~result.omega-resolvable, arg1.omega-resolvable]
status: lean
lean: TopologyByExample.OmegaResolvableSpace.of_kolmogorov
---
## Statement

If the [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
of $X$ is [ω-resolvable](../properties/omega-resolvable.md), then so is $X$.

## Proof

Every open set is a union of indistinguishability classes,
so the quotient map is open. Apply the
[open map theorem](open-map-omega-resolvable-preimage.md). $\blacksquare$
