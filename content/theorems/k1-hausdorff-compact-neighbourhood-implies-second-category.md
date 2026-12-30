---
name: 'A $k_1$-Hausdorff space with a compact neighbourhood is of second category'
kind: implication
hypotheses: [k1-hausdorff, ~nowhere-locally-compact]
conclusion: second-category
status: lean
lean: TopologyByExample.CompactTests.KOneHausdorff.secondCategory
---
## Statement

Every [$k_1$-Hausdorff](../properties/k1-hausdorff.md) space in which
[some point has a compact neighbourhood](../properties/nowhere-locally-compact.md)
is [of second category](../properties/second-category.md).

## Proof

Take a compact set $K$ with nonempty interior. It is Hausdorff by
hypothesis, hence [R₁](t2-implies-r1.md). The
[proof for R₁ spaces](r1-compact-neighbourhood-implies-second-category.md)
uses the separation axiom only on $K$. Starting inside its interior,
the same decreasing sequence of relatively closed sets gives a point
common to any sequence of dense open sets in the ambient space.
$\blacksquare$
