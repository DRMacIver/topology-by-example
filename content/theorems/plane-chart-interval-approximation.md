---
name: Approximation of interval maps by ambient plane charts
kind: general
status: lean
lean: TopologyByExample.ArcLike.exists_approximating_plane_chart
references:
  - {source: nadler-continuum-theory, locator: "2.35, pp. 32–33"}
---
## Statement

Let $H:\mathbb R^2\to\mathbb R^2$ be a homeomorphism, let $f:I\to I$
be continuous, and let $\varepsilon>0$. There is a homeomorphism
$G:\mathbb R^2\to\mathbb R^2$ such that
$$\|G(t,0)-H(f(t),0)\|_\infty<\varepsilon\qquad(t\in I).$$

## Proof

Extend $f$ continuously to $p:\mathbb R\to\mathbb R$ by keeping it
constant outside $I$. For $\alpha>0$, define
$$T_\alpha(t,s)=\bigl(p(t)+s,\ \alpha(t-p(t)-s)\bigr).$$
This is a homeomorphism with inverse
$$T_\alpha^{-1}(u,v)=\bigl(u+v/\alpha,\ u-p(u+v/\alpha)\bigr).$$
On the horizontal unit interval it has the form
$$T_\alpha(t,0)=\bigl(f(t),\alpha(t-f(t))\bigr).$$
For $0<\alpha\le1$, these points and $(f(t),0)$ lie in the compact
rectangle $I\times[-1,1]$, and their distance is at most $\alpha$.
Uniform continuity of $H$ on this rectangle makes
$G=H\circ T_\alpha$ satisfy the desired inequality when $\alpha$ is
sufficiently small. $\blacksquare$
