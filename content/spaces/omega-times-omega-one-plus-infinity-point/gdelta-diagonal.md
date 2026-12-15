---
value: true
status: lean
lean: TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint.isGδ_diagonal
---
Choose an injection $g : \omega_1 \to [-1, 1]$. The map $f(n, \alpha) = (\tfrac{1}{n+1}, \tfrac{g(\alpha)}{n+1})$, $f(\infty) = (0, 0)$ is injective. It is continuous at each isolated point, and at $\infty$ because $\|f(n, \alpha)\| \le \tfrac{2}{n+1}$ and the first coordinate tends to $\infty$ along every net converging to $\infty$. The diagonal of the space is the preimage of the diagonal of the plane under $f \times f$; the latter is closed, hence a $G_\delta$ in the metrizable space $(\mathbb{R}^2)^2$, so the diagonal of the space is a $G_\delta$. $\blacksquare$
