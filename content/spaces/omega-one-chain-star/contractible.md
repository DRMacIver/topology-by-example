---
value: true
status: lean
lean: TopologyByExample.OrdinalChainStar.contractible
---
## Proof

Write $X$ for the space. Let $f,g\colon X\to X$ be continuous with $f(x)\le g(x)$ for every $x$. Then $f$ and $g$ are homotopic: use $f$ at time $0$ and $g$ at all positive times. The inverse image of an open set $V$ is $(f^{-1}(V)\times[0,1])\cup(g^{-1}(V)\times(0,1])$, because $f^{-1}(V)\subseteq g^{-1}(V)$, and this set is open.

Let $c$ fix $r$ and send $(\alpha,\beta)$ to $(\alpha,0)$. It preserves the order, so it is continuous, and $c(x)\le x$ and $c(x)\le r$ for every point $x$. Hence the identity and the constant map at $r$ are both homotopic to $c$. $\blacksquare$
