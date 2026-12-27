---
value: true
status: lean
lean: TopologyByExample.SpokedCircle.semiSimple
---
*At a point off the core.* Suppose $x=\alpha_q(s)$ with $s>0$.
The open neighbourhood $\{y:m_q(y)>0\}$ is homeomorphic to $(0,1]$
via $m_q$, with inverse $\alpha_q$. Straight lines to $s$ in this
interval contract every loop based at $x$ while fixing its basepoint.

*At a core point.* Let $x=j(z)$ and choose $w\in A$ different from
$z$. Use the neighbourhood $\pi^{-1}(A\setminus\{w\})$ of $x$.
Every loop $p$ there based at $x$ is
[homotopic relative to its endpoints](results/homotopy-into-core.md)
to $j\circ\pi\circ p$. The latter lies on the core with $j(w)$ removed.
This is an open arc, homeomorphic to an interval, so the loop contracts
there through loops based at $x$. $\blacksquare$
