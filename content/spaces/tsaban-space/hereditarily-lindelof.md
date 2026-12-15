---
value: true
status: lean
lean: TopologyByExample.TsabanSpace.hereditarilyLindelofSpace
lean_proof: TopologyByExample.TsabanSpace.hereditarilyLindelofSpace required_pos_ch
---
## Proof

By Juhász's criterion, a subspace $Y$ of $2^{\omega_1}$ is hereditarily Lindelöf provided that,
for every pattern $b$ of positive length $m$ and every family $F$ of pairwise disjoint increasing
$m$-tuples, countably many of the cylinders $[b, s]$ with $s \in F$ cover
$Y \cap \bigcup_{s \in F} [b, s]$. Let $b$ and $F$ be given; we may assume $F$ uncountable. An
approximation argument gives a countable ordinal $\delta$ and an injective sequence of tuples of
$F$ below $\delta$ along which the points of $X$ converge to points already available at stage
$\delta$. This countable subfamily of $F$ is enumerated as $F_\alpha$ at some stage
$\alpha \ge \delta$, so $O_\alpha$ is formed from it, and
$O_\alpha \subseteq \bigcup_{s \in F_\alpha} [b, s]$. Every point of $X$ lies in $O_\alpha$ or is
supported below $\alpha$: a point $q_\gamma$ is admitted only if it lies in $G_\beta \cap 2^\beta$
for some $\beta$, and $G_\beta \subseteq O_\alpha$ when $\beta > \alpha$, while
$2^\beta \subseteq 2^\alpha$ when $\beta \le \alpha$; the zero point is supported below
$\alpha$. So every point of $X$ either lies in one of the countably many cylinders $[b, s]$ with
$s \in F_\alpha$, or lies in $2^\alpha$, which is second countable; there countably many cylinders
from $F$ suffice as well. $\blacksquare$
