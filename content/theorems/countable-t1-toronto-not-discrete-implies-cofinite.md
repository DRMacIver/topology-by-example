---
name: Countable T₁ Toronto spaces are discrete or cofinite
kind: implication
hypotheses: [toronto, countable, t1, ~discrete]
conclusion: has-cofinite-topology
status: lean
lean: TopologyByExample.TorontoSpace.cofinite_of_countable
---
## Statement

Every [countable](../properties/countable.md) [T₁](../properties/t1.md)
[Toronto space](../properties/toronto.md) is either
[discrete](../properties/discrete.md) or carries the
[cofinite topology](../properties/has-cofinite-topology.md).
Conversely, both [discrete spaces](discrete-implies-toronto.md) and
[cofinite spaces](has-cofinite-topology-implies-toronto.md) are Toronto.

## Proof

Suppose $X$ is nondiscrete. It is infinite since finite T₁ spaces are
discrete. If $X$ has an isolated point, its isolated points
[are dense](toronto-isolates-dense.md). A finite subset of a T₁ space
is closed, so this dense set must be infinite. It is then a countably
infinite discrete subspace, homeomorphic to $X$ by the Toronto property.
This contradicts nondiscreteness.

Thus $X$ has no isolated points, so each proper closed subset
[has smaller cardinality than $X$](toronto-small-closed.md) and hence is
finite. Since every finite set is closed by T₁, the closed sets of $X$
are exactly the finite sets and $X$ itself. This is the cofinite
topology. $\blacksquare$
