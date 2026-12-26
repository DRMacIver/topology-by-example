---
name: Locally countable spaces of Euler characteristic zero are basically disconnected
kind: implication
hypotheses: [locally-countable, euler-characteristic-zero]
conclusion: basically-disconnected
status: lean
lean: TopologyByExample.DegreeZeroHomology.basicallyDisconnected_of_euler
---
## Statement

Every [locally countable](../properties/locally-countable.md) space of
[Euler characteristic zero](../properties/euler-characteristic-zero.md)
is [basically disconnected](../properties/basically-disconnected.md).

## Proof

Since $H_0(X;\mathbb Q)$ is finite-dimensional, every continuous
real-valued function has [finite image](degree-zero-locally-countable-real-images.md).
The nonzero part of the image is closed in the real line. Its inverse
image, the cozero set, is therefore clopen and has open closure.
$\blacksquare$
