---
name: An element of order two over the marked cover
order: 5
status: lean
lean: TopologyByExample.TriangleGroups.PermutedPower.markedClass
---
## Statement

The [marked cover](marked-cover.md) $B$ has fundamental group
$K$ at every point. In $H_5(B\times M;\mathbb Z)$ there is an
element of order two killed by projection onto $B$.

## Proof

The quotient projection $U\to B$ is a covering because
neighbourhoods disjoint from their nonidentity $\Gamma$-translates
have the same property for $K$. The space $U$ is contractible,
so $B$ is path connected with fundamental group $K$.

The [sign character](../../../theorems/permuted-power-character.md)
detects a nonzero class of order two in the abelianization of $K$.
Crossing the corresponding first homology class of $B$ with a
generator of $H_4(M;\mathbb Z)$ gives the required
[product class](../../../theorems/permuted-power-product-class.md). $\blacksquare$
