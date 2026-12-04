---
value: false
status: lean
lean: TopologyByExample.SierpinskiCircle.not_stronglyConnectedSpace
---
## Proof

Define $f : X \to \mathbb{R}$ by $f(w) = \operatorname{Re}(\pi(w))$. Because $\pi : X \to S^1$ is continuous and $z \mapsto \operatorname{Re} z$ is continuous on $S^1$, the map $f$ is continuous. Since $f(d) = \operatorname{Re}(-1) = -1$ and $f(\iota(1)) = \operatorname{Re}(1) = 1$, $f$ is nonconstant, so $X$ is not strongly connected. $\blacksquare$
