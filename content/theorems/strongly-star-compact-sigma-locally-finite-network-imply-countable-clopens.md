---
name: Counting clopens in strongly star-compact spaces with σ-locally finite networks
kind: implication
hypotheses: [strongly-star-compact, sigma-locally-finite-network]
conclusion: countably-many-clopen-sets
status: lean
lean: TopologyByExample.StarCover.StronglyStarCompact.countablyManyClopenSets
---
## Statement

Every [strongly star-compact](../properties/strongly-star-compact.md)
space with a [σ-locally finite network](../properties/sigma-locally-finite-network.md)
has [countably many clopen sets](../properties/countably-many-clopen-sets.md).

## Proof

Map $X$ to its [clopen image](pointwise-function-space-clopen-image.md)
$Q(X)$ by recording membership in every clopen set. This Hausdorff
continuous image has a
[countable network](strongly-star-compact-sigma-locally-finite-network-hausdorff-images.md).
It is [strongly star-compact](point-star-continuous-images.md), hence
[star-compact](strongly-star-compact-implies-star-compact.md) and
therefore [pseudocompact](star-compact-implies-pseudocompact.md).

It follows that $Q(X)$ has
[countably many clopen sets](pseudocompact-countable-network-imply-countable-clopens.md).
Each clopen set of $X$ is the inverse image of one of these, obtained
by requiring its coordinate to equal $1$. $\blacksquare$
