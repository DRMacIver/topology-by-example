---
name: A space with at most one point is the empty space or the one-point space
kind: characterisation
hypotheses: [subsingleton]
spaces: [empty-space, one-point-space]
status: lean
lean: TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton
---
## Statement

Every space that [has at most one point](../properties/subsingleton.md) is
homeomorphic to the [empty space](../spaces/empty-space/index.md) or to the
[one-point space](../spaces/one-point-space/index.md).

## Proof

Let $X$ have at most one point. If $X$ is empty, the empty map is a homeomorphism
from $X$ to the empty space. Otherwise $X = \{x\}$, and the only map
$X \to \{\ast\}$ is a bijection; it is a homeomorphism, since each of the two
spaces has exactly the open sets $\emptyset$ and the whole space. $\blacksquare$
