---
name: From σ-relative compactness to σ-compactness for hereditarily Lindelöf $k$-Menger spaces under PFA
kind: implication
hypotheses: [hereditarily-lindelof, sigma-relatively-compact, k-menger]
conclusion: sigma-compact
axioms: [pfa]
status: lean
lean: TopologyByExample.Bisequential.sigma_hereditarilyLindelof
lean_proof: "@TopologyByExample.Bisequential.sigma_hereditarilyLindelof X t h3 a1 h1 h2"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md). Every
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md),
[σ-relatively compact](../properties/sigma-relatively-compact.md)
[$k$-Menger](../properties/k-menger.md) space is
[σ-compact](../properties/sigma-compact.md).

## Proof

Write the space as a countable union of sets $B_n$ such that each open
cover has a finite subfamily covering any fixed $B_n$. Enlarge each
$B_n$ to a [compact set](pfa-relative-traces-bounds.md). This gives a
countable compact cover. $\blacksquare$
