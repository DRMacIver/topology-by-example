---
name: A disjoint sum is locally arc connected iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: locally-arc-connected
status: lean
lean: TopologyByExample.locallyInjectivelyPathConnectedSpace_sum_iff
---
## Statement

$X\sqcup Y$ is [locally arc connected](../properties/locally-arc-connected.md)
if and only if both $X$ and $Y$ are locally arc connected.

## Proof

*If both summands are locally arc connected.* Each summand is open in the
sum. A point in either summand therefore has a basis of open arc-connected
neighbourhoods in the sum, obtained from its neighbourhoods in that summand.

*If the sum is locally arc connected.* The inclusions of the summands are
open embeddings. Apply [inheritance along open embeddings](open-embedding-locally-arc-connected.md)
to each inclusion. $\blacksquare$
