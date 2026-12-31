---
name: From σ-relative compactness to σ-compactness for $k$-Menger $k_1$-spaces under PFA
kind: implication
hypotheses: [k1-space, sigma-relatively-compact, k-menger]
conclusion: sigma-compact
axioms: [pfa]
status: lean
lean: TopologyByExample.Bisequential.sigma_kOne
lean_proof: "TopologyByExample.Bisequential.sigma_kOne (X := X) h3 a1"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
Every [σ-relatively compact](../properties/sigma-relatively-compact.md),
[$k$-Menger](../properties/k-menger.md)
[$k_1$-space](../properties/k1-space.md)
is [σ-compact](../properties/sigma-compact.md).

## Proof

Write $X=\bigcup_n B_n$ so that every open cover of $X$ has a finite
subfamily covering $B_n$ for each $n$. Enlarge each $B_n$ to a
[compact subset of $X$](bisequential-compact-bounds.md). These compact
sets still cover $X$. $\blacksquare$
