---
value: false
status: lean
lean: TopologyByExample.TowerHull.not_countablyTightSpace
---
For indices $\alpha<\beta$ let $m_{\alpha,\beta}=\frac12c(\alpha)+\frac12c(\beta)$, a point of $K$. Its coordinate at $\alpha$ is $\frac12$, so $m_{\alpha,\beta}\notin A\cup\{0\}$. Let $M$ be the set of the points $(m_{\alpha,\beta},0)$ with $\alpha<\beta<\tau$, and let $o=(0,0)$. We show that $o$ lies in the closure of $M$, but not in the closure of any countable subset of $M$.

Let $V$ be an open neighbourhood of the origin in $\mathbb R^X$. We may assume that it is given by conditions on finitely many coordinates. The coordinates of $m_{\alpha,\beta}$ at natural numbers are $0$, and the coordinate at an index $\gamma$ is $0$ if $\gamma<\alpha<\beta$. The ordinal $\tau$ has no greatest element, so there are $\alpha<\beta$ larger than the finitely many indices involved. Then $m_{\alpha,\beta}\in V$. So $((V\cap K)\setminus A)\times\{0\}$ contains a point of $M$.

Let $M'$ be a countable subset of $M$. [Every countable set of indices is strictly bounded](../../theorems/tower-countable-sets-bounded.md), so there is an index $\delta$ with $\beta<\delta$ for all points $(m_{\alpha,\beta},0)$ of $M'$. The coordinate of $m_{\alpha,\beta}$ at $\delta$ is then $1$. The points of the space over the points $f\in K$ with $f_\delta=1$ form a closed set. It contains $M'$ but not $o$. $\blacksquare$
