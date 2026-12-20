---
name: Compact-open group operations pass to sums with a connected summand
kind: transfer
operator: sum
clauses:
  - [~arg1.connected, ~arg1.compact-open-homeo-group, ~arg2.compact-open-homeo-group, result.compact-open-homeo-group]
  - [~arg2.connected, ~arg1.compact-open-homeo-group, ~arg2.compact-open-homeo-group, result.compact-open-homeo-group]
status: lean
lean: TopologyByExample.IndependentProjection.compactOpenHomeoGroup_sum_iff_of_connected
lean_proof: >-
  ⟨fun hc hx hy ↦ (TopologyByExample.IndependentProjection.compactOpenHomeoGroup_sum_iff_of_connected
    (X := X) (Y := Y) (Or.inl hc)).mpr ⟨hx, hy⟩,
   fun hc hx hy ↦ (TopologyByExample.IndependentProjection.compactOpenHomeoGroup_sum_iff_of_connected
    (X := X) (Y := Y) (Or.inr hc)).mpr ⟨hx, hy⟩⟩
---
## Statement

Suppose the homeomorphism groups of $X$ and $Y$ are
[topological groups in the compact-open topology](../properties/compact-open-homeo-group.md),
and at least one of $X$ and $Y$ is [connected](../properties/connected.md).
Then the homeomorphism group of the [sum](../operators/sum.md)
$X\sqcup Y$ is a topological group in the compact-open topology.

## Proof

Assume that $X$ is connected. The subgroup $K$ preserving the two
summands is a neighbourhood of the identity. Indeed, if $X$ is nonempty,
choose $x\in X$. The single compact-open condition $h(\{x\})\subseteq X$
implies $h(X)=X$ because $h(X)$ and $X$ are intersecting connected
clopen sets. If $X$ is empty there is no condition to impose.

Restriction identifies $K$ with the product of the two summand groups,
including their topologies. Every compact-open condition on a summand
is one on the sum, since the summand is open. Conversely, any compact
test set in the sum splits into its compact intersections with the two
closed summands. On $K$ the corresponding condition is the conjunction
of the two tests on these intersections.

Thus composition and inversion are continuous at the identity pair
and the identity, respectively. Left and right translations by fixed
homeomorphisms are homeomorphisms for the compact-open topology, as
they act on the tests by taking inverse images of open sets or images
of compact sets. Translating gives continuity everywhere.
$\blacksquare$
