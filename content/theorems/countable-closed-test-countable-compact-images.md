---
name: Compactness of countable images by testing countable closed sets
kind: general
concerns:
  properties: [compact, countable, sequential, unique-sequential-limits]
status: lean
lean: TopologyByExample.isCompact_image_of_countable_closed_preimages
---
## Statement

Suppose $X$ is [sequential](../properties/sequential.md) with
[unique sequential limits](../properties/unique-sequential-limits.md)
and $f\colon Y\to X$ is a map. If inverse images of countable
closed subsets of $X$ are closed, then for each compact $K\subseteq Y$
with $f(K)$ countable, $f(K)$ is compact.

## Proof

The image $f(K)$ is countable
and [closed](countable-closed-test-compact-images.md). For every
closed $F\subseteq X$ the inverse image of $f(K)\cap F$ is therefore
closed. Its intersection with $K$ is the inverse image of $F$ under
$f|_K$. Thus the restriction is continuous and its image compact. $\blacksquare$
