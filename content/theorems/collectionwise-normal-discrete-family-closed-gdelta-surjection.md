---
name: A closed Gδ subspace mapping onto the indices of a discrete family
kind: general
concerns: {properties: [collectionwise-normal, strongly-star-lindelof]}
status: lean
lean: TopologyByExample.IsDiscreteFamily.closed_gdelta_onto
---
## Statement

Let $(F_i)_{i\in I}$ be a discrete family of nonempty closed sets in
a [collectionwise normal](../properties/collectionwise-normal.md) space
$X$. There is a locally constant surjection from a closed $G_\delta$
subspace of $X$ onto $I$.

## Proof

Choose pairwise disjoint open sets $U_i$ with $F_i\subseteq U_i$.
The union $F=\bigcup_i F_i$ is closed by local finiteness.
Since $X$ is [normal](collectionwise-normal-implies-normal.md),
[Urysohn's lemma](urysohns-lemma.md) gives a continuous map
$g:X\to[0,1]$ equal to zero on $F$ and one outside $\bigcup_i U_i$.
Then $Z=g^{-1}(\{0\})$ is a closed $G_\delta$ with
$F\subseteq Z\subseteq\bigcup_i U_i$. The sets $Z\cap U_i$ partition
$Z$ into relatively open sets, each containing $F_i$. Sending all of
$Z\cap U_i$ to $i$ gives the required map. $\blacksquare$
