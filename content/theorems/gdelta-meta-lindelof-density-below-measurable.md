---
name: A measurable cardinal bound from meta-Lindelöfness and small density
kind: implication
hypotheses: [meta-lindelof, density-at-most-c, gdelta-points]
conclusion: below-measurable
status: lean
lean: TopologyByExample.BelowMeasurable.of_gdelta_meta_density
---
## Statement

Every [meta-Lindelöf](../properties/meta-lindelof.md) space with
[$G_\delta$ points](../properties/gdelta-points.md) and
[density at most $\mathfrak c$](../properties/density-at-most-c.md)
has [cardinality below every measurable cardinal](../properties/below-measurable.md).

## Proof

If there were a free countably complete ultrafilter on $X$, each
point would have an open neighbourhood outside it. As in the
[countable order argument](gdelta-countable-order-below-measurable.md),
no family of at most $\mathfrak c$ sets outside it could cover $X$.

Take a point-countable open refinement of this cover. Each nonempty
member meets a fixed dense set of size at most $\mathfrak c$, and
each point of that set lies in only countably many members. Thus at
most $\mathfrak c$ members suffice, a contradiction. $\blacksquare$
