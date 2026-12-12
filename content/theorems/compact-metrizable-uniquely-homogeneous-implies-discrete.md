---
name: Compact metrizable uniquely homogeneous spaces are discrete
kind: implication
hypotheses: [compact, metrizable, uniquely-homogeneous]
conclusion: discrete
status: lean
lean: TopologyByExample.HomeoGroups.compact_metrizable_uniquelyHomogeneous_discrete
references:
  - {source: van-mill-2013-unique-homogeneity, locator: "Proof of the Barit and Renaud theorem, compact case"}
---
## Statement

Every [compact](../properties/compact.md)
[metrizable](../properties/metrizable.md)
[uniquely homogeneous](../properties/uniquely-homogeneous.md) space
is [discrete](../properties/discrete.md).

## Proof

Suppose $X$ is nonempty and fix a compatible metric.
Represent each homeomorphism $g$ by the pair $(g,g^{-1})$ in
$C(X,X)^2$ with the topology of uniform convergence.
The pairs of mutually inverse maps form a closed set, since composition
is continuous by uniform continuity on the compact domain. Thus this
is a Polish group, since $C(X,X)$ is separable and completely metrizable
in the uniform metric. Inversion interchanges the two coordinates.

The group acts continuously and transitively on $X$. By the Effros
open mapping theorem, for a continuous transitive action of a Polish
group on a nonempty Polish space, every orbit map is open.
Fix $x\in X$. Unique homogeneity makes the orbit map $g\mapsto g(x)$
bijective, so it is a homeomorphism. Transporting the group structure
along this map gives $X$ a compatible topological group structure.
Now apply the [compact Hausdorff case with a compatible group structure](compact-t2-uniquely-homogeneous-admits-group-implies-discrete.md).
$\blacksquare$
