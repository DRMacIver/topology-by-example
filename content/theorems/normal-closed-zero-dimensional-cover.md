---
name: Countable closed covers by Lindelöf zero-dimensional spaces
kind: general
status: lean
lean: TopologyByExample.PolishSpaces.weaklyInfiniteDimensional_of_closed_cover
concerns:
  properties: [normal, lindelof, zero-dimensional, weakly-infinite-dimensional]
---
## Statement

Suppose a [normal](../properties/normal.md) space $X$ is the union of countably many closed [Lindelöf](../properties/lindelof.md) [zero-dimensional](../properties/zero-dimensional.md) subspaces $Z_n$. Then $X$ is [weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md).

## Proof

Given disjoint closed pairs $(A_n,B_n)$, we construct the $n$th partition to miss $Z_n$.

Cover $Z_n$ by relatively clopen sets each missing $A_n$ or $B_n$. Take a countable subcover, and remove from each member the union of the finitely many earlier ones. This partitions $Z_n$ into relatively open pieces. Put the pieces that miss $B_n$ into $P$ and the rest into $Q$. Thus $P$ and $Q$ are complementary clopen subsets of $Z_n$ containing $A_n\cap Z_n$ and $B_n\cap Z_n$, respectively.

Since $Z_n$ is closed, $A_n\cup P$ and $B_n\cup Q$ are disjoint closed sets in $X$. Give them disjoint open neighbourhoods by normality. The complement of their union is a partition missing $Z_n$. The partitions have empty total intersection because the $Z_n$ cover $X$. $\blacksquare$
