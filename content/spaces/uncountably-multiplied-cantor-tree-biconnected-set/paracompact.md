---
value: false
status: lean
lean: TopologyByExample.LiphamMultiplied.UncountablyMultipliedPlanar.not_paracompactSpace
---
## Proof

The sheets $X_\alpha$ form an open cover of $Y$, and $X_\alpha$ is the only one containing $p_\alpha$. Suppose that $\mathcal V$ is a locally finite open refinement covering $Y$, and choose $V_\alpha\in\mathcal V$ containing $p_\alpha$. Then $V_\alpha\subseteq X_\alpha$, so the sets $V_\alpha$ are distinct. Every neighbourhood $N$ of $p_0$ meets every $V_\alpha$: the sets $\sigma_0^{-1}(N)$ and $\sigma_\alpha^{-1}(V_\alpha)$ are neighbourhoods of $p$ in $X$, so they have a common point $x\ne p$, and $x$ lies in $N\cap V_\alpha$. This contradicts local finiteness at $p_0$. $\blacksquare$
