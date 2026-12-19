---
value: true
status: lean
lean: TopologyByExample.BranchingRay.fixed
---
Write $r_\alpha$ for the point with zero history at height
$(\alpha,0)$, for $0<\alpha<\omega_1$. Every pair of points lies
above some $r_\alpha$, since heights are ordered in reverse and
histories vanish at sufficiently small heights.

Given a homeomorphism $g$, start with $x_0=r_1$ and choose
$x_{n+1}=r_{\alpha_{n+1}}$ below both $g(x_n)$ and $g^{-1}(x_n)$.
Put $\alpha=\sup_n\alpha_n$, with $\alpha_0=1$. This is still a
countable ordinal. Then $x=r_\alpha$ is the greatest lower bound
of the $x_n$. Indeed, a lower bound has ordinal coordinate at least
$\alpha$, hence height at most that of $x$, and its history agrees
with the zero history below its height.

As $g$ [preserves the order](t0.md), $g(x)$ and $g^{-1}(x)$ are
both lower bounds of all $x_n$. Thus $g(x)\le x$ and $g^{-1}(x)\le x$,
giving $g(x)=x$. $\blacksquare$
