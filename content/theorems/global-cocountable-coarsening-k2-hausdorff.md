---
name: Global cocountable coarsening and the compact coincidence test
kind: general
concerns:
  properties: [sequential, lindelof, k2-hausdorff]
status: lean
lean: TopologyByExample.CocountableOpens.kTwoHausdorff_of_lindelof
---
## Statement

Let $X$ be [sequential](../properties/sequential.md),
[Lindelöf](../properties/lindelof.md) and
[$k_2$-Hausdorff](../properties/k2-hausdorff.md). Retain only
the empty set and the open sets with countable complement.
The resulting space is $k_2$-Hausdorff.

## Proof

The identity back to $X$ has closed inverse images of countable
closed sets. Each closed countably compact subset of $X$ is compact,
since it is Lindelöf. Apply the
[countable closed set test for injections](countable-closed-test-k2-hausdorff.md). $\blacksquare$
