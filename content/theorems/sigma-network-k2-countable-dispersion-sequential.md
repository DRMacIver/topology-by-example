---
name: Sequentiality from a countable dispersion set and a $\sigma$-locally finite network
kind: implication
hypotheses: [sigma-locally-finite-network, k2-space, has-countable-dispersion-set]
conclusion: sequential
status: lean
lean: TopologyByExample.CompactRadialLayers.sequential_network_of_dispersion
---
## Statement

Suppose $X$ is [compactly generated](../properties/k2-space.md)
and has a [$\sigma$-locally finite network](../properties/sigma-locally-finite-network.md).
If $X$ has a [countable dispersion set](../properties/has-countable-dispersion-set.md),
then $X$ is [sequential](../properties/sequential.md).

## Proof

For a sequentially closed set $A$, the
[network lemma](compact-subspaces-sigma-network.md) gives compactness
of $A\cap C$ for each compact $C$ and controls subsequential cluster
points in $C$. Apply the [closedness argument](compact-tests-countable-dispersion.md)
with $C=f[K]$ for each continuous map $f$ from a compact Hausdorff
space $K$. The subsequence step there uses only sequences in $A\cap C$
and cluster points obtained as images of cluster points in $K$.
These are cluster points in $C$, so the argument gives closedness of $A$. $\blacksquare$
