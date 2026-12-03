---
value: false
status: lean
lean: TopologyByExample.DyadicSolenoid.not_totallyPathDisconnectedSpace
---
Define $\gamma : I \to \Sigma_2$ by
$$\gamma(t) = \bigl(\exp(it/2^n)\bigr)_{n \in \mathbb{N}} \qquad (t \in I = [0, 1]).$$
Each coordinate map is continuous, and $(\exp(it/2^{n+1}))^2 = \exp(it/2^n)$ for every
$n \in \mathbb{N}$, so $\gamma$ is a continuous path in $\Sigma_2$. Its $0$-th coordinate
$t \mapsto e^{it}$ is injective on $[0, 1]$ because $1 < 2\pi$, so $\gamma$ is injective and
in particular nonconstant. Hence $\Sigma_2$ has a path component with more than one point,
so it is not totally path disconnected. (Since $I$ is compact and $\Sigma_2$ is Hausdorff,
$\gamma$ is in fact a topological embedding, so its image is an arc.) $\blacksquare$
