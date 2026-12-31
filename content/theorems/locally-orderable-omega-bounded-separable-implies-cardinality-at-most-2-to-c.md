---
name: Locally orderable ω-bounded separable spaces have cardinality at most 2ᶜ
kind: implication
hypotheses: [locally-orderable, omega-bounded, separable]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.card_le_two_pow_continuum_of_locallyOrderable_of_omegaBounded_of_separable
---
## Statement

Every [locally orderable](../properties/locally-orderable.md), [$\omega$-bounded](../properties/omega-bounded.md), [separable](../properties/separable.md) space has [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

Being $\omega$-bounded and separable forces $X$ to be compact (see [$\omega$-bounded separable spaces are compact](omega-bounded-separable-implies-compact.md)), and every [locally orderable space is locally Hausdorff](locally-orderable-implies-locally-hausdorff.md). Therefore $X$ has cardinality at most $2^{\mathfrak{c}}$ by [compact locally Hausdorff separable spaces have cardinality at most $2^{\mathfrak{c}}$](compact-locally-hausdorff-separable-implies-cardinality-at-most-2-to-c.md). $\blacksquare$
