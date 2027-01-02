---
property: compact-open-homeo-group
value: true
when: [translated]
status: lean
lean: TopologyByExample.SharpGraphs.AdditiveGraph.compactOpen
lean_proof: 'TopologyByExample.SharpGraphs.AdditiveGraph.compactOpen D U (.inl h_translated)'
---
Every [homeomorphism](uniquely-homogeneous.md) $f$ of $X$ has the form $y\mapsto\pm y+x$, so that
$$
f(y)-f(y')=\pm(y-y')\qquad(y,y'\in X)
$$
in $V\times U$. Give $\mathrm{Homeo}(X)$ the compact-open topology. Then $f\mapsto f(y)$ is continuous for every $y\in X$. We show that $(f,y)\mapsto f(y)$ and
$(f,y)\mapsto f^{-1}(y)$ are continuous and use the criterion on [jointly continuous evaluation](../../../theorems/joint-evaluation-homeomorphism-group.md).

Let $(g,z)$ tend to $(f,y)$. Then
$$
g(z)-f(y)=\pm(z-y)+\big(g(y)-f(y)\big)
$$
tends to $0$, since a term that tends to $0$ still does so after arbitrary changes of sign. For the second map put $y_0=f^{-1}(y)$. Then
$$
g^{-1}(z)-y_0=\pm\big(z-g(y_0)\big),
$$
and $z-g(y_0)$ tends to $y-f(y_0)=0$. $\blacksquare$
