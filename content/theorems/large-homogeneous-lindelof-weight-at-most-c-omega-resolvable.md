---
name: Disjoint dense sets in large homogeneous Lindelöf spaces
kind: implication
hypotheses: [homogeneous, lindelof, weight-at-most-c, ~cardinality-less-than-c]
conclusion: omega-resolvable
status: lean
lean: TopologyByExample.OmegaResolvableSpace.of_homogeneous
---
## Statement

Every [homogeneous](../properties/homogeneous.md)
[Lindelöf](../properties/lindelof.md) space of
[weight at most the continuum](../properties/weight-at-most-c.md)
and [cardinality at least the continuum](../properties/cardinality-less-than-c.md)
is [ω-resolvable](../properties/omega-resolvable.md).

## Proof

Fix a nonempty open set $U$. By homogeneity the images of $U$ under
homeomorphisms of the space cover it. Countably many suffice by
Lindelöfness. If $|U|<\mathfrak c$, this would bound the cardinality
of the whole space by $\aleph_0\cdot|U|<\mathfrak c$.

Thus every nonempty open set has size at least $\mathfrak c$. Apply
the [basis criterion](large-open-sets-omega-resolvable.md) to a basis
of size at most $\mathfrak c$. $\blacksquare$
