---
value: false
status: lean
lean: TopologyByExample.LiphamMultiplied.MultipliedPlanar.not_paracompactSpace
---
## Proof

The sheets $X_n$ form an open cover of $Y$, and $X_n$ is the only one containing
$p_n$. Suppose that $\mathcal{V}$ is a locally finite open refinement covering
$Y$, and choose $V_n \in \mathcal{V}$ containing $p_n$. Then
$V_n \subseteq X_n$, so the sets $V_n$ are distinct.

Every neighbourhood $N$ of $p_0$ meets every $V_n$: the sets
$\sigma_0^{-1}(N)$ and $\sigma_n^{-1}(V_n)$ are neighbourhoods of $p$ in $X$, so
they have a common point $x \ne p$, and $x$ lies in $N \cap V_n$. This
contradicts local finiteness at $p_0$. $\blacksquare$
