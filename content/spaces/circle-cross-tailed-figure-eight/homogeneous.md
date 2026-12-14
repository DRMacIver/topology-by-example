---
value: false
status: lean
lean: TopologyByExample.TailedFigureEight.circle_not_homogeneous
---
Let $J$ be an open arc of the circle and let $T_0$ be the tail with its attachment point removed, a half-open interval whose closed end is the free end of the tail. The set $J\times T_0$ is open in the product and homeomorphic to the half-strip $S=(0,1)\times[0,1)$, with the free end corresponding to the edge $(0,1)\times\{0\}$. Let $x$ correspond to a point $(s,0)$ of this edge and $y$ to a point $(s,\tfrac12)$. We show that no homeomorphism $h$ of the product takes $x$ to $y$, so the product is not homogeneous.

*Small punctured neighbourhoods of $x$ are contractible.* For small $\varepsilon>0$ the half-discs $W_\varepsilon=\{z\in S:\lvert z-(s,0)\rvert<\varepsilon\}$ form a base of open neighbourhoods of $x$. Each $W_\varepsilon\setminus\{x\}$ is star-shaped about $(s,\varepsilon/2)$, since the segment from that point to any other point of $W_\varepsilon\setminus\{x\}$ meets the edge of $S$ at most at its far end. Hence $W_\varepsilon\setminus\{x\}$ is contractible.

*Small neighbourhoods of $y$ are not.* Let $D\subseteq S$ be an open disc centred at $(s,\tfrac12)$. Every open neighbourhood $W\subseteq D$ of $y$ contains a small circle centred at $y$. That circle winds once around $y$, so it is not null-homotopic in $D\setminus\{y\}$, nor therefore in $W\setminus\{y\}$. Hence no such $W\setminus\{y\}$ is contractible.

*Conclusion.* If $h(x)=y$, then $h^{-1}(D)$ is a neighbourhood of $x$ and so contains some $W_\varepsilon$. The image $h(W_\varepsilon)$ is an open neighbourhood of $y$ inside $D$, and $h(W_\varepsilon)\setminus\{y\}$ is homeomorphic to the contractible space $W_\varepsilon\setminus\{x\}$. This contradicts the previous paragraph. $\blacksquare$
