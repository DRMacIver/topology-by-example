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
[metrizable](../properties/metrizable.md) if and only if the space is
[pseudometrizable](../properties/pseudometrizable.md).

## Proof

Let $q:X\to X_0$ be the quotient map and $s:X_0\to X$ a map choosing a point of each fibre. Every
open set of $X$ is a union of fibres, so the open sets of $X$ are exactly the sets $q^{-1}(V)$ with
$V$ open in $X_0$, and $s^{-1}(q^{-1}(V))=V$. Hence $q$ and $s$ both induce the topology on their
domains.
Pseudometrizability passes to any space whose topology is induced by a map into a
pseudometrizable space. Thus a metric on $X_0$ pulls back along $q$ to a pseudometric inducing
the topology of $X$. Conversely a pseudometric on $X$ pulls back along $s$ to one on $X_0$.
The quotient [is T₀](kolmogorov-quotient-t0.md), and
[a pseudometrizable T₀ space is metrizable](pseudometrizable-t0-implies-metrizable.md). $\blacksquare$
