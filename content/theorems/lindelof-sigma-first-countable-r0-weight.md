---
name: 'First-countable R₀ Lindelöf Σ-spaces have weight at most the continuum'
kind: implication
hypotheses: [first-countable, r0, lindelof-sigma]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.LindelofSigma.first_weight
---
## Statement

Every [first-countable](../properties/first-countable.md) [R₀](../properties/r0.md)
[Lindelöf Σ-space](../properties/lindelof-sigma.md) has
[weight at most the continuum](../properties/weight-at-most-c.md).

## Proof

Its Kolmogorov quotient is [first countable](kolmogorov-quotient-first-countable.md)
and has [at most continuum many points](kolmogorov-lindelof-sigma-first-countable-r0-cardinality.md).
Taking the union of countable local bases gives a
[base of size at most the continuum](first-countable-cardinality-at-most-c-implies-weight-at-most-c.md).
The bound [lifts to the space](kolmogorov-quotient-weight-at-most-c.md).
$\blacksquare$
