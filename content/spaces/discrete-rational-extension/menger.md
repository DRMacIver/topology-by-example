---
value: false
status: lean
lean: TopologyByExample.MengerMore.discrete_rational
---
Apply the [tree of covers from rational cuts](../sorgenfrey-line/menger.md) with $g$ the identity into the usual real line and $D$ the irrationals. The map is continuous, and $\mathbb Q$ is open since each rational is isolated. Thus for each rational $q$,
$$
(X\setminus D)\cup\{x:g(x)\ge q\}=\mathbb Q\cup(q,\infty)
$$
is open. Every irrational in $(0,1/4)$ occurs in $g[D]$, as required. $\blacksquare$
