---
name: "Testing ω-resolvability on small subspaces"
kind: general
concerns: {properties: [omega-resolvable]}
status: lean
lean: TopologyByExample.OmegaResolvableSpace.iff_subspaces
---
## Statement

A space $X$ is [ω-resolvable](../properties/omega-resolvable.md) if and only if every
nonempty open set contains a nonempty ω-resolvable subspace.

## Proof

If $X$ is ω-resolvable, the open set itself suffices by
[pulling back along its inclusion](open-map-omega-resolvable-preimage.md).
Conversely, a sequence of disjoint dense sets in a nonempty subspace
has common closure in $X$, namely the closure of the subspace.
Apply the [local sequence test](omega-resolvable-local-sequences.md). $\blacksquare$
