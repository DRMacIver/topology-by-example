---
value: false
status: lean
lean: TopologyByExample.MainClosures.compactDispersionCantor_not_locallyCompactSpace
---
## Proof

Let $x_0 = 0^{\omega}$ and let $y_1 = (1, 0, 0, \dots)$ so that $g(y_1) = 1/2$. The open set $W = q(\{(x, y) : (x = x_0 \Rightarrow y_0 = 1) \text{ and } y \neq 1^{\omega}\})$ contains $q(x_0, y_1)$ but excludes $q(x_0, y_2)$ where $y_2 = (0, 1, 1, \dots)$ also has $g(y_2) = 1/2$. Any neighbourhood $K \subseteq W$ of $q(x_0, y_1)$ contains points $q(x^{(n)}, y)$ with $x^{(n)} \to x_0$ and $g(y) = t < 1/2$ fixed; removing the limit point $q(x_0, y_2) \notin W$ leaves an infinite closed discrete subset of $K$, so $K$ is not compact. $\blacksquare$
