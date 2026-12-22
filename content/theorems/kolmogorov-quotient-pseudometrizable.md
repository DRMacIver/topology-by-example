---
name: Pseudometrisability and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.pseudometrizable, result.metrizable]
  - [~result.metrizable, arg1.pseudometrizable]
status: lean
lean: TopologyByExample.KolmogorovQuotient.metrizableSpace_iff_pseudoMetrizableSpace_clause
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of a space is
[metrisable](../properties/metrizable.md) if and only if the space is
[pseudometrisable](../properties/pseudometrizable.md).

## Proof

Let $q:X\to X_0$ be the quotient map and $s:X_0\to X$ a map choosing a point of each fibre. Both
induce the topology on their domains, since every open set of $X$ is a union of fibres.
Pseudometrisability passes to any space whose topology is induced by a map into a
pseudometrisable space. Thus a metric on $X_0$ pulls back along $q$ to a pseudometric inducing
the topology of $X$. Conversely a pseudometric on $X$ restricts along $s$ to one on $X_0$, and a
pseudometrisable T₀ space is metrisable. $\blacksquare$
