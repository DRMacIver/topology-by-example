---
name: A disjoint sum is locally injectively path connected iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: locally-injectively-path-connected
status: lean
lean: TopologyByExample.locallyInjectivelyPathConnectedSpace_sum_iff
---
## Statement

$X\sqcup Y$ is [locally injectively path connected](../properties/locally-injectively-path-connected.md)
if and only if both $X$ and $Y$ are locally injectively path connected.

## Proof

*If both summands are locally injectively path connected.* Each summand is open in the
sum. A point in either summand therefore has a basis of open injectively path connected
neighbourhoods in the sum, obtained from its neighbourhoods in that summand.

*If the sum is locally injectively path connected.* The inclusions of the summands are
open embeddings. Apply [inheritance along open embeddings](open-embedding-locally-injectively-path-connected.md)
to each inclusion. $\blacksquare$
