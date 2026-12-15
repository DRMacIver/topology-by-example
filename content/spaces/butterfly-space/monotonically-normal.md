---
value: true
status: lean
lean: TopologyByExample.SatV2.monotonicallyNormal_butterfly
---
For an open set $U\ni p$ choose $\varepsilon(p,U)\in(0,1]$: for $p=(x,0)$ with $\{p\}\cup W_\varepsilon(x)\subseteq U$, and for $p=(c,e)$ above the axis with $\varepsilon\le e$ and the Euclidean disc $D(p,\varepsilon)$ in $U$. Put $\mu(p,U)=\{p\}\cup W_{\varepsilon/4}(x)$ at an axis point and $\mu(p,U)=D(p,\varepsilon/2)$ above the axis; these are open. Suppose $\mu(s,U)\cap\mu(t,V)\ni z$; we show $s\in V$ or $t\in U$.

* Both above the axis: $|s-t|<(\varepsilon_s+\varepsilon_t)/2\le\max(\varepsilon_s,\varepsilon_t)$, so $t\in D(s,\varepsilon_s)\subseteq U$ or $s\in V$.
* Both on the axis, $s=(x,0)$, $t=(a,0)$: $|x-a|<(\varepsilon_s+\varepsilon_t)/4<\max(\varepsilon_s,\varepsilon_t)$, and if $\varepsilon_s$ is the larger then $t\in\{s\}\cup W_{\varepsilon_s}(x)\subseteq U$; otherwise $s\in V$.
* Mixed, $s=(x,0)$ with $\delta=\varepsilon/4\le1/4$ and $t=q=(c,e)$ with radius $\rho\le e/2$: a common point $z$ has $z_2>e/2>0$, so $z\in W_\delta(x)$; put $\tau=|z_1-x|$, so $0<\tau<\delta$ and $z_2<\delta\tau$. Then $e<2\delta\tau$ and $|c-z_1|<\rho<\delta\tau$, whence $|c-x|<(1+\delta)\tau<\varepsilon$ and $|c-x|\ge\tau/2$, so $e<4\delta|c-x|=\varepsilon|c-x|$. Thus $q\in W_\varepsilon(x)\subseteq U$. The case of $s$ above the axis and $t$ on it is symmetric.

The space is $T_1$, so it is monotonically normal. $\blacksquare$
