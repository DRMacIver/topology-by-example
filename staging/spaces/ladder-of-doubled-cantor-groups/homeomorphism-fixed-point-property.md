---
value: true
status: lean
lean: TopologyByExample.RigidLadder.fixedPoint
---
For a countable limit ordinal $\delta$ let $L_\delta$ be the set of all points of $Z$ with index less than $\delta$. This set is open, because $E_{\varepsilon,0}\subseteq L_\delta$ for every limit ordinal $\varepsilon<\delta$, with the sets $E_{\varepsilon,m}$ in the theorem on the [topology](results/topology.md).

*The closure of $L_\delta$ is $L_\delta\cup\{z_\delta\}$.* Every set $E_{\delta,m}$ meets $L_\delta$, so $z_\delta$ belongs to the closure. If $\alpha\ge\delta$, then $S_\alpha$ is open and does not meet $L_\delta$. Let $\varepsilon>\delta$ be a countable limit ordinal. Then there is an $m$ with $a_\varepsilon(n)>\delta$ for all $n\ge m$, and $E_{\varepsilon,m}$ does not
meet $L_\delta$.

Let $h$ be a homeomorphism of $Z$.

*There is a countable limit ordinal $\delta$ with $h(L_\delta)=L_\delta$.* Let $\alpha$ be a countable ordinal. For $\beta\leq\alpha$ the set $h(S_\beta)$ is compact, so the indices of its points are bounded by a countable ordinal, and the same is true for $h^{-1}(S_\beta)$. There are only countably many $\beta\le\alpha$ and countably many points $z_\varepsilon$ with $\varepsilon\le\alpha$. So there is a countable ordinal
$k(\alpha)>\alpha$ such that $h$ and $h^{-1}$ map all points with index at most $\alpha$ to points with index less than $k(\alpha)$. Put $\alpha_0=0$ and $\alpha_{n+1}=k(\alpha_n)$, and let $\delta$ be the supremum of the strictly increasing sequence $(\alpha_n)$. Then $\delta$ is a countable limit ordinal, and $h$ and $h^{-1}$ map $L_\delta$ into $L_\delta$.

So $h$ maps the closure of $L_\delta$ onto itself, and hence $h(z_\delta)=z_\delta$. $\blacksquare$
