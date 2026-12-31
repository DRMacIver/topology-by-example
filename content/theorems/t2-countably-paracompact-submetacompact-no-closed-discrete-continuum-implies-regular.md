---
name: 'Countably paracompact submetacompact Hausdorff spaces without closed discrete sets of size continuum are regular'
kind: implication
hypotheses: [t2, countably-paracompact, submetacompact, ~closed-discrete-continuum]
conclusion: regular
status: lean
lean: TopologyByExample.MetacompactRegularity.of_extent
---
## Statement

Every [countably paracompact](../properties/countably-paracompact.md),
[submetacompact](../properties/submetacompact.md) [Hausdorff](../properties/t2.md)
space that fails [regularity](../properties/regular.md) has a
[closed discrete subspace of size at least the continuum](../properties/closed-discrete-continuum.md).

## Proof

Otherwise all closed discrete subspaces have cardinality less than
$\mathfrak c$, hence below every measurable cardinal. Indeed, if a
countably complete ultrafilter lives on a subset of $2^{\mathbb N}$,
then for each coordinate it chooses a bit. The intersection of the
chosen sets still belongs to the ultrafilter and contains at most
one point. Apply the [regularity criterion](submetacompact-regularity-criterion.md).
$\blacksquare$
