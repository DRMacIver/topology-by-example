---
name: Coarsenings that retain maps from compactly generated domains
kind: general
concerns:
  properties: [sequential, unique-sequential-limits, countably-compact, compact, k2-space]
status: lean
lean: TopologyByExample.continuous_comp_iff_of_countable_closed_images
---
## Statement

Let $X$ be [sequential](../properties/sequential.md) with
[unique sequential limits](../properties/unique-sequential-limits.md),
and assume every closed [countably compact](../properties/countably-compact.md) subset of $X$ is compact.
Let $e\colon X\to Y$ be a continuous bijection taking countable
closed sets to closed sets. If $D$ is [compactly generated](../properties/k2-space.md),
then for any $f\colon D\to X$ the composite $e\circ f$ is
continuous if and only if $f$ is continuous.

## Proof

*Continuity after coarsening.* Compose with $e$.

*Continuity before coarsening.* For each countable
closed $C\subseteq X$ the set
$f^{-1}(C)=(e\circ f)^{-1}(e(C))$ is closed. Apply the
[countable closed set test on compactly generated domains](countable-closed-test-compactly-generated.md). $\blacksquare$
