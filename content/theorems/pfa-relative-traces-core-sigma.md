---
name: Compact neighbourhoods in σ-compact core-compact $k$-Menger spaces under PFA
kind: implication
hypotheses: [sigma-compact, core-compact, k-menger]
conclusion: weakly-locally-compact
axioms: [pfa]
status: lean
lean: TopologyByExample.Bisequential.core_sigmaCompact
lean_proof: "@TopologyByExample.Bisequential.core_sigmaCompact X t h3 a1 h1 h2"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md). Every
[σ-compact](../properties/sigma-compact.md),
[core-compact](../properties/core-compact.md)
[$k$-Menger](../properties/k-menger.md) space is
[weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

Core-compactness gives each point an open neighbourhood $U$ such
that any open cover of the space has a finite subfamily covering
$U$. A [compact set containing $U$](pfa-relative-traces-bounds.md)
is a compact neighbourhood of the point. $\blacksquare$
