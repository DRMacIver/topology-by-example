---
name: 'First-countable R₀ Lindelöf Σ-spaces with a torsion homeomorphism group have size at most the continuum'
kind: implication
hypotheses: [first-countable, r0, torsion-homeomorphism-group, lindelof-sigma]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.LindelofSigma.first_torsion
---
## Statement

Every [first-countable](../properties/first-countable.md) [R₀](../properties/r0.md)
[Lindelöf Σ-space](../properties/lindelof-sigma.md) with
[a torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

There are [at most continuum many fibres](kolmogorov-lindelof-sigma-first-countable-r0-cardinality.md)
of the Kolmogorov quotient map.
Every permutation within a fibre preserves all open sets.

In an infinite fibre take a doubly infinite sequence of distinct
points and shift by one along the sequence, fixing the rest of the
space. This homeomorphism has infinite order. Thus all fibres are finite.

Apply the [countable fibre bound](kolmogorov-countable-fibres-cardinality.md).
$\blacksquare$
