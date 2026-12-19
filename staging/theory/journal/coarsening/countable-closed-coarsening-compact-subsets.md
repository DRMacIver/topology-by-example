---
name: Coarsenings that retain compact subsets
kind: general
concerns:
  properties: [sequential, unique-sequential-limits, countably-compact, compact]
status: lean
lean: TopologyByExample.isCompact_image_iff_of_countable_closed_images
---
## Statement

Let $X$ be [sequential](../properties/sequential.md) with
[unique sequential limits](../properties/unique-sequential-limits.md),
and assume every closed [countably compact](../properties/countably-compact.md)
subset of $X$ is compact. Let $e\colon X\to Y$ be a continuous
bijection taking countable closed sets to closed sets. Then for
every $K\subseteq X$,
$$e(K)\text{ is compact}\quad\Longleftrightarrow\quad K\text{ is compact}.$$

## Proof

The reverse implication follows by continuity. The inverse function
has closed inverse images of all countable closed subsets of $X$.
If $e(K)$ is compact, its image under this function is
[closed](countable-closed-test-compact-images.md) and
[countably compact](countable-closed-test-countably-compact-images.md)
in $X$. This image is $K$, hence $K$ is compact. $\blacksquare$
