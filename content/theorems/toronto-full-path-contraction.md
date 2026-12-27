---
name: A path giving contractibility of a Toronto space
kind: general
concerns: {properties: [toronto, t1, path-connected, contractible]}
status: lean
lean: TopologyByExample.TorontoSpace.contractible_of_full_path
---
## Statement

Let $X$ be an infinite [path connected](../properties/path-connected.md)
[T₁](../properties/t1.md) [Toronto space](../properties/toronto.md).
If the image of a path has cardinality $|X|$, then $X$ is
[contractible](../properties/contractible.md).

## Proof

The domain of the path is the compact second countable space $[0,1]$.
Apply the [compact image criterion](toronto-full-compact-image-contraction.md).
$\blacksquare$
