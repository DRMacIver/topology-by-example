---
value: false
status: lean
lean: TopologyByExample.ErdosSplit.Erdos.not_zeroDimensionalSpace
---
## Proof

Suppose $A \subseteq X$ is a clopen neighbourhood of a point $x_0 \in \pi^{-1}(0)$ contained in $\pi^{-1}(B(0, 1))$. Since $A$ is clopen in the Lindelöf space $X$, it is covered by countably many basic open sets and therefore depends on only countably many coordinates in $\omega_1 \times \mathbb{R}$. Outside the preimage of the countable set $T \subseteq \mathbb{Q}^{\mathbb{N}}$ of recipe centres for those coordinates, the membership of $x$ in $A$ depends only on $\pi(x)$, giving a nonempty bounded clopen subset $W$ of $E \setminus f^{-1}(T)$.

However, any slice of $E$ obtained by fixing a finite prefix and splicing a dyadic sequence along even indices and an arbitrary point of complete Erdős space along odd indices gives an isometric copy of complete Erdős space inside $E$. Because there are $2^{\aleph_0}$ pairwise disjoint slices as the even tail varies, one slice misses the countable set $f^{-1}(T)$. Pulling $W$ back to this slice produces a nonempty bounded clopen subset of complete Erdős space, which does not exist. $\blacksquare$
