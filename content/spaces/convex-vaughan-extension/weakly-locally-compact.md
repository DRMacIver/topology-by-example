---
value: false
status: lean
lean: TopologyByExample.ConvexVaughanExtension.not_weaklyLocallyCompactSpace
---
Let $x_0\in V$ be a point of rank $0$ and let $q=\delta_{x_0}$. Suppose that $q$ has a compact neighbourhood $C$ in $E$.

The map $(t,z)\mapsto(1-t)q+tz$ from $[0,1]\times[0,1]^{\mathcal B}$ to $\mathbb R^{\mathcal B}$ is continuous and maps $\{0\}\times[0,1]^{\mathcal B}$ to $q$. The cube $[0,1]^{\mathcal B}$ is compact, so there is $t>0$ such that $(1-t)q+t\delta_x\in C$ for all $x\in V$.

For $\alpha<\omega_1$ let $D_\alpha=\{p\in C:p(V_\alpha)\le1-t\}$. This is a closed subset of $C$. It is nonempty: if $x$ has rank $\alpha+1$, then $q(V_\alpha)=1$ and $\delta_x(V_\alpha)=0$, so the point $(1-t)q+t\delta_x$ of $C$ has the value $1-t$ at $V_\alpha$. The sets $D_\alpha$ decrease as $\alpha$ increases, because $p(V_\alpha)\le p(V_\beta)$ for $\alpha\le\beta$. Since $C$ is compact, there is a point $p$ that lies in all sets $D_\alpha$. But $p\in E_\alpha$ for some $\alpha<\omega_1$, and then $p(V_\alpha)=1>1-t$, a contradiction. $\blacksquare$
