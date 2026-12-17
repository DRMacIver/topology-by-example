---
name: Every Kolmogorov quotient is T₀
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [result.t0]
status: lean
lean: TopologyByExample.KolmogorovQuotient.t0Space
---
## Statement

For every topological space $X$, the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ is [T₀](../properties/t0.md).

## Proof

Any two topologically indistinguishable points of $\operatorname{KQ}(X)$ lift to indistinguishable points of $X$, and hence represent the same equivalence class. $\blacksquare$
