---
value: true
status: lean
lean: TopologyByExample.LiphamUniformPort.UniformPortPlank.regularSpace
---
## Proof

Let $W$ be an open set containing $x$. We find a closed neighbourhood of $x$ inside $W$, using that $Y$ is metrizable. The deleted Tychonoff plank $B$ is completely regular, hence regular, being a subspace of a compact Hausdorff space.

*Case $x=(b,y)$ with $y\notin P$.* Take a closed neighbourhood $K$ of $y$ in $Y$ inside $c_b^{-1}(W)\setminus P$. Then $c_b(K)$ is a closed neighbourhood of $x$ inside $W$.

*Case $x=q$, an apex other than $p_0$.* For each $b\in B$ take a closed neighbourhood $K_b\subseteq c_b^{-1}(W)$ of $q$ that meets $P$ only in $q$. The set $\bigcup_{b\in B}c_b(K_b)$ is a neighbourhood of $q$ inside $W$. It is closed, since its preimage under $c_b$ is $K_b$ and it misses $B$.

*Case $x=b\in B$.* Take a closed neighbourhood $C\subseteq W\cap B$ of $b$ in $B$, and for each $e\in C$ a closed neighbourhood $K_e\subseteq c_e^{-1}(W)$ of $p_0$ that meets $P$ only in $p_0$. The set $N=\bigcup_{e\in C}c_e(K_e)$ is a neighbourhood of $b$ inside $W$. It is closed, since $N\cap B=C$ and $c_e^{-1}(N)$ is $K_e$ for $e\in C$ and empty otherwise. $\blacksquare$
