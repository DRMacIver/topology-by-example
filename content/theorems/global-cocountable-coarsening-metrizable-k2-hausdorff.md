---
name: The compact coincidence test in globally coarsened metrizable spaces
kind: general
concerns:
  properties: [metrizable, k2-hausdorff]
status: lean
lean: TopologyByExample.CocountableOpens.kTwoHausdorff_of_metrizable
---
## Statement

If $X$ is [metrizable](../properties/metrizable.md), keeping just
the empty set and the open sets with countable complement gives a
[$k_2$-Hausdorff](../properties/k2-hausdorff.md) space.

## Proof

In the original space all coincidence sets of continuous maps
are closed by Hausdorffness. The space is sequential, and every
countably compact subset is sequentially compact and hence compact.
Every countable closed set remains closed in the new topology.
Apply the [compact coincidence test for injections](countable-closed-test-k2-hausdorff.md)
to the identity back to the original space. $\blacksquare$
