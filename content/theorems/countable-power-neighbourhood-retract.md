---
name: "Every neighbourhood in a countable power contains a retract homeomorphic to the power"
kind: general
concerns: {properties: [locally-second-countable, locally-countable-k-network, locally-countable-network, locally-separable, locally-ccc, locally-lindelof, locally-sigma-compact]}
status: lean
lean: TopologyByExample.countablePower_retract_nhds
---
## Statement

Every neighbourhood $S$ of a point $x$ in the [countable power](../operators/countable-power.md)
$X^{\mathbb N}$ contains a retract homeomorphic to $X^{\mathbb N}$.

## Proof

Choose a basic open set containing $x$ and contained in $S$. All the
coordinates restricted by this open set occur among the first $n$
coordinates for some $n$. Prefixing each sequence by the first $n$
terms of $x$ therefore gives a continuous map from the power into $S$.
Deleting the first $n$ terms gives a continuous left inverse. Their
composite in the other order retracts $S$ onto the image. $\blacksquare$
