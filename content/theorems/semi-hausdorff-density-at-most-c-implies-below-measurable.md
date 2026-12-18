---
name: Semi-Hausdorff spaces of density at most the continuum lie below every measurable cardinal
kind: implication
hypotheses: [semi-hausdorff, density-at-most-c]
conclusion: below-measurable
status: lean
lean: TopologyByExample.BelowMeasurable.of_semiHausdorff_density
---
## Statement

Every [semi-Hausdorff](../properties/semi-hausdorff.md) space of
[density at most the continuum](../properties/density-at-most-c.md)
has [cardinality below every measurable cardinal](../properties/below-measurable.md).

## Proof

The [cardinality argument for semiregular T₀ spaces](t0-semiregular-density-at-most-c-implies-below-measurable.md)
only uses the separation hypotheses to distinguish points by regular open
sets. Here this follows directly from the semi-Hausdorff condition. The
regular open sets are determined by their traces on a dense set of size at
most $\mathfrak c$, and each point is determined by the regular open sets
containing it. Hence the same bound applies. $\blacksquare$
