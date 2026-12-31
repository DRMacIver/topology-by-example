---
name: 'Two tests for regularity of countably paracompact submetacompact spaces'
kind: general
concerns:
  properties: [t2, countably-paracompact, submetacompact, countable-tightness, below-measurable, regular]
status: lean
lean: TopologyByExample.MetacompactRegularity.of_submetacompact
---
## Statement

A [Hausdorff](../properties/t2.md), [countably paracompact](../properties/countably-paracompact.md),
[submetacompact](../properties/submetacompact.md) space $X$ is
[regular](../properties/regular.md) if either

* every closed discrete subspace has size [below every measurable cardinal](../properties/below-measurable.md), or
* $X$ has [countable tightness](../properties/countable-tightness.md).

## Proof

Fix $x\notin F$ with $F$ closed. Call $U$ good if $x\notin\overline U$.
Hausdorff separation covers $F$ by good open sets. We use the
[discrete family test](submetacompact-discrete-family-cover.md).

Suppose $(G_i)_{i\in I}$ is a discrete family of nonempty closed sets, each
contained in a good open set. Every subunion is closed. In the first case,
choosing one point from each $G_i$ gives a closed discrete subspace, so
every countably complete ultrafilter on $I$ is principal. Hence
[Claim 3 of the metacompact argument](below-measurable-countably-paracompact-metacompact-t2-implies-regular.md)
puts the whole union in one good open set. In the second case use the
[countable tightness argument](countable-tightness-countably-paracompact-metacompact-t2-implies-regular.md)
for the same claim. Both arguments use only countable paracompactness
and the indicated hypothesis once the family has been obtained.

The test gives a countable cover of $F$ by good open sets. Adjoin
$X\setminus F$ and take a locally finite open refinement. Its members
meeting $F$ have closures missing $x$, and by local finiteness the union
of those closures is closed. Thus the union of these members is a good
open neighbourhood of $F$. $\blacksquare$
