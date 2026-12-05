---
value: true
status: lean
lean: TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp.biconnectedSpace
lean_proof: TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp.biconnectedSpace required_pos_diamond
---
## Proof

Because [Miller's biconnected set](../miller-biconnected-set/index.md) is widely connected, $M \setminus \{p\}$ is connected, so its homeomorphic copy $\{(x, g(x)) : x \in M \setminus \{p\}\}$ is a connected dense subspace of $X(D)$ and $X(D)$ is connected.

Let $\pi : X(D) \to M$ be the first projection. Since both $N$ and $L$ are totally disconnected, $D = N \sqcup L$ is totally disconnected, and every fibre of $\pi$ is either a singleton or homeomorphic to $D$. Hence any connected subset $S \subseteq X(D)$ with at least two points has a connected image $\pi(S) \subseteq M$ with at least two points. Under the continuum hypothesis, any two connected subsets of $M$ with at least two points have infinite intersection; in particular, if $A, B \subseteq X(D)$ were disjoint connected subsets each with at least two points, then $\pi(A) \cap \pi(B)$ would be infinite, whereas $\pi$ is injective outside the single fibre $\pi^{-1}(\{p\})$, forcing $\pi(A) \cap \pi(B) \subseteq \{p\}$. Therefore $X(D)$ is biconnected. $\blacksquare$
