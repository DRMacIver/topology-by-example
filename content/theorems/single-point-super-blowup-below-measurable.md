---
name: The double-power-continuum single-point indiscrete blow-up and measurable cardinals
kind: transfer
operator: single-point-super-blowup
rule: iff-all
property: below-measurable
status: lean
lean: TopologyByExample.SinglePointSuperBlowUp.below_iff
---
## Statement

The [double-power-continuum single-point indiscrete blow-up](../operators/single-point-super-blowup.md)
of $X$ has [cardinality below every measurable cardinal](../properties/below-measurable.md)
if and only if $X$ does.

## Proof

The original set injects into the enlarged one. For the converse,
the real line has cardinality below every measurable cardinal, and
this bound is preserved by taking power sets. Indeed, let $\mathcal U$
be a countably complete ultrafilter on $\mathcal P(A)$ for a set $A$
below every measurable cardinal. For each $a\in A$ choose the member
of $\mathcal U$ prescribing whether a subset contains $a$.
Their intersection is a singleton. If its complement belonged to
$\mathcal U$, choosing on that complement a violated prescription
would give a countably complete ultrafilter on $A$ with no singleton,
a contradiction.

Thus $\mathcal P(\mathcal P(\mathbb R))$ has the required bound.
Apply the [sum theorem](sum-below-measurable.md)
to $X$ and this set, since the enlarged set injects into their disjoint sum.
$\blacksquare$
