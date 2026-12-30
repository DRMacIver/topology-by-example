---
name: Disjoint clopen neighbourhoods for countably many labels on a nowhere dense set
kind: general
concerns: {properties: [p-space, nodec, t1]}
status: lean
lean: TopologyByExample.ColourGraph.ClopenOnNowhereDense.labels
---
## Statement

Let $D$ be a $T_1$ [P-space](../properties/p-space.md) in which every nowhere dense set has
a clopen neighbourhood inside each of its open neighbourhoods.
Suppose $(E_n)$ is a countable disjoint family with nowhere dense
union and $U_n$ is open with $E_n\subseteq U_n$.
There exist pairwise disjoint clopen sets $C_n$ with
$E_n\subseteq C_n\subseteq U_n$ and clopen union.

## Proof

Every subset $A$ of the union is closed. For each $x\notin A$
take a clopen neighbourhood of $A$ inside $D\setminus\{x\}$.

Choose clopen $B_n$ containing $E_n$ inside
$U_n\setminus\bigcup_{m\ne n}E_m$. Remove all the other $B_m$
from each $B_n$ to get $C_n$. This preserves the required inclusions
and makes the sets disjoint. Countable unions of clopen sets are
clopen by the P-space property. $\blacksquare$
