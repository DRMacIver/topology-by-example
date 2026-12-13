---
name: Spaces of cardinality at most $2^{\mathfrak c}$ lie below every measurable cardinal
kind: implication
hypotheses: [cardinality-at-most-2-to-c]
conclusion: below-measurable
status: lean
lean: TopologyByExample.BelowMeasurable.two_continuum
---
## Statement

Spaces of cardinality at most $2^{\mathfrak c}$ lie below every measurable cardinal.

## Proof

Every countably complete ultrafilter on a countable set is principal.
Suppose this holds for a set $A$. For a countably complete ultrafilter
on $\mathcal P(A)$, let $B$ consist of the points of $A$ that belong
to almost every subset, where “almost every” refers to this ultrafilter.
If almost every subset differs from $B$, choose a point of disagreement
for each such subset and extend this choice arbitrarily to $B$. The image
ultrafilter on $A$ is principal, so a fixed point witnesses disagreement
almost everywhere, contrary to the definition of $B$.

Apply this argument twice starting with the natural numbers. The property
passes to subsets by taking the image ultrafilter under inclusion. $\blacksquare$
