---
name: Sequentiality in countable dimension from a $\sigma$-locally finite network
kind: implication
hypotheses: [sigma-locally-finite-network, k2-space, countable-dimensional]
conclusion: sequential
status: lean
lean: TopologyByExample.CompactRadialLayers.sequential_network_of_countableDimensional
---
## Statement

Suppose $X$ is [compactly generated](../properties/k2-space.md)
and has a [$\sigma$-locally finite network](../properties/sigma-locally-finite-network.md).
If $X$ is [countable-dimensional](../properties/countable-dimensional.md),
then $X$ is [sequential](../properties/sequential.md).

## Proof

For a sequentially closed set $A$, the
[network lemma](compact-subspaces-sigma-network.md) gives compactness
of $A\cap C$ for each compact $C$ and controls subsequential cluster
points in $C$. Apply the [closedness argument](compact-tests-countable-dimension.md)
with $C=f[K]$ for each continuous map $f$ from a compact Hausdorff
space $K$. The subsequence step there uses only sequences in $A\cap C$
and cluster points obtained as images of cluster points in $K$.
These are cluster points in $C$, so the argument gives closedness of $A$. $\blacksquare$
