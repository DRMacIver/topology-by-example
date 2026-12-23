---
value: false
status: lean
lean: TopologyByExample.ConvexVaughanExtension.not_ccc
---
For $\alpha<\omega_1$ let
$$O_\alpha=\{p\in E:p(V_{\alpha+1})-p(V_\alpha)>\tfrac12\}.$$
This set is open. It is nonempty, because it contains $\delta_x$ for each point $x\in V$ of rank $\alpha+1$.

Let $\alpha<\beta<\omega_1$ and suppose that $p\in O_\alpha\cap O_\beta$. The values of $p$ lie in $[0,1]$, and $p(V_{\alpha+1})\le p(V_\beta)$. So
$$1\ge p(V_{\beta+1})-p(V_\alpha)\ge\bigl(p(V_{\beta+1})-p(V_\beta)\bigr)+\bigl(p(V_{\alpha+1})-p(V_\alpha)\bigr)>1,$$
a contradiction. So the sets $O_\alpha$ are uncountably many pairwise disjoint nonempty open sets. $\blacksquare$
