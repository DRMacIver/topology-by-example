---
value: false
status: lean
lean: TopologyByExample.BoxRealPower.not_totallyPathDisconnected
---
## Proof

Define $\gamma : I \to X$ by $\gamma(t)(0) = t$ and $\gamma(t)(n) = 0$ for all $n \ge 1$. For any
basic open box $\prod_{n \in \mathbb{N}} U_n$, its preimage under $\gamma$ is $U_0 \cap I$ if
$0 \in U_n$ for all $n \ge 1$, and $\emptyset$ otherwise; both are open in $I$. Thus $\gamma$ is a
continuous nonconstant path from $\gamma(0)$ to $\gamma(1)$, so $X$ is not totally path
disconnected. $\blacksquare$
