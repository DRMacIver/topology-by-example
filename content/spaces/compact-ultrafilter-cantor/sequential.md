---
value: false
status: lean
lean: TopologyByExample.MainClosures.compactUltrafilterCantor_not_sequentialSpace
---
## Proof

The set $A = \mathbb{N} \cup \{\infty\}$ is sequentially closed: any sequence in $A$ that is not eventually constant has a subsequence of distinct elements of $\mathbb{N}$, which converges to $\infty \in A$ and cannot converge to any point $(x, y) \in C \times C$ with $y = 1^{\omega}$ (as a free ultrafilter on $\mathbb{N}$ contains no sequence's tail from both a set and its complement, so any injective sequence in $\mathbb{N}$ splits into two disjoint infinite sets, one outside the ultrafilter). Yet $A$ is not closed, because $(0^{\omega}, 1^{\omega}) \in \overline{\mathbb{N}} \setminus A$. $\blacksquare$
