---
name: 'First-countable R₀ Lindelöf Σ-spaces with a countable dispersion set have size at most the continuum'
kind: implication
hypotheses: [first-countable, r0, has-countable-dispersion-set, lindelof-sigma]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.LindelofSigma.first_dispersion
---
## Statement

Every [first-countable](../properties/first-countable.md) [R₀](../properties/r0.md)
[Lindelöf Σ-space](../properties/lindelof-sigma.md) with
[a countable dispersion set](../properties/has-countable-dispersion-set.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

There are [at most continuum many fibres](kolmogorov-lindelof-sigma-first-countable-r0-cardinality.md)
of the Kolmogorov quotient map.

Any two points in one fibre form a connected pair. Thus each fibre
has at most one point outside the countable dispersion set, so is
countable.

Apply the [countable fibre bound](kolmogorov-countable-fibres-cardinality.md).
$\blacksquare$
