---
name: A large cofinite subspace of a Toronto space at a regular cardinal
kind: general
concerns: {properties: [has-cofinite-topology, toronto, contractible]}
status: lean
lean: TopologyByExample.TorontoSpace.contractible_of_cofinite
---
## Statement

Let $X$ be a [Toronto space](../properties/toronto.md) of infinite
regular cardinality $\lambda$, with $2^\mu<2^\lambda$ for each
$\mu<\lambda$. Suppose $X$ has a subspace $S$ with the
[cofinite topology](../properties/has-cofinite-topology.md) and $|S|$
is at least the [compact partition number](compact-partition-number.md).
Then $X$ is [contractible](../properties/contractible.md).

## Proof

If $X$ is not T₁ it is
[already contractible](infinite-toronto-not-t1-implies-contractible.md).
Otherwise the [nonconstant path](cofinite-path-threshold.md) in $S$
makes $X$ [path connected](infinite-toronto-not-totally-path-disconnected-implies-path-connected.md).
It has no isolated points, since any isolated singleton would be
clopen. Thus $X$ admits a [well-order with closed initial segments
in proper closed sets](toronto-closed-initial-segments.md).
The uncountable subspace $S$ must be
[dense](closed-initial-segments-cofinite-dense.md).
It follows that [the whole space contracts](dense-cofinite-subspace-contraction.md).
$\blacksquare$
