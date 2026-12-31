---
name: 'Hemicompactness of compactly coherent radial $\alpha_4$ spaces with the $k$-Menger property under PFA'
kind: implication
hypotheses: [radial, alpha-4, k1-space, k-menger]
conclusion: hemicompact
axioms: [pfa]
status: lean
lean: TopologyByExample.Bisequential.hemicompact_kOne
lean_proof: "@TopologyByExample.Bisequential.hemicompact_kOne X t h1 h2 h3 h4 a1"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
Every [compactly coherent](../properties/k1-space.md)
[radial](../properties/radial.md)
[$\alpha_4$](../properties/alpha-4.md)
[$k$-Menger](../properties/k-menger.md) space is
[hemicompact](../properties/hemicompact.md).

## Proof

The space admits [eventual finite selections](pfa-radial-eventual-selections.md)
for $k$-covers. By compact coherence the sets meeting every compact set finitely are
locally finite, by the first step of the
[relative compactness argument](compact-finite-p-ideal-dichotomy.md),
and form a [$P$-ideal](eventual-compact-p-ideal.md).
In particular, given a sequence of infinite such sets, one such set
meets each of them infinitely often. Thus the space is
[σ-compact](alpha-two-compact-finite.md), which suffices for
[hemicompactness](pfa-radial-sigma-hemicompact.md). $\blacksquare$
