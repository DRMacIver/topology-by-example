---
name: From σ-relative compactness to σ-compactness for $k$-Menger pseudoradial spaces under PFA
kind: implication
hypotheses: [pseudoradial, sigma-relatively-compact, k-menger]
conclusion: sigma-compact
axioms: [pfa]
status: lean
lean: TopologyByExample.Bisequential.sigma_pseudoradial
lean_proof: "TopologyByExample.Bisequential.sigma_pseudoradial (X := X) h3 a1"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
Every [σ-relatively compact](../properties/sigma-relatively-compact.md),
[$k$-Menger](../properties/k-menger.md)
[pseudoradial space](../properties/pseudoradial.md)
is [σ-compact](../properties/sigma-compact.md).

## Proof

Write $X=\bigcup_n B_n$ so that every open cover of $X$ has a finite
subfamily covering $B_n$ for each $n$. Enlarge each $B_n$ to a
[compact subset of $X$](bisequential-compact-bounds.md). These compact
sets still cover $X$. $\blacksquare$
