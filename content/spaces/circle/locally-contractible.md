---
value: true
status: lean
lean: TopologyByExample.SatV3.circle_localContractible
---
Every point $x$ of the circle is the image of $0$ under an open embedding $e : \mathbb{R} \to S^1$: take the standard chart $\mathbb{R} \hookrightarrow S^1$ and rotate it so that it sends $0$ to $x$. If $U$ is a neighbourhood of $x$, then $e^{-1}(U)$ is a neighbourhood of $0$ in $\mathbb{R}$, so it contains an interval $(-\varepsilon, \varepsilon)$. The image $e\bigl((-\varepsilon,\varepsilon)\bigr)$ is open in $S^1$, contained in $U$, and homeomorphic to an interval, hence contractible. So every neighbourhood of every point contains an open contractible neighbourhood of that point. $\blacksquare$
