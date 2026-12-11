---
name: Continuum many germs survive finite pointwise constraints in second-countable CDH spaces
kind: general
concerns:
  properties: [second-countable, countable-dense-homogeneous, has-isolated-point]
status: lean
lean: TopologyByExample.HomeoGroups.mk_germsFixing_finite
---
## Statement

Let $x$ be a non-isolated point of a [second-countable](../properties/second-countable.md) [countable dense homogeneous](../properties/countable-dense-homogeneous.md) space $X$. Two homeomorphisms have the same *germ at $x$* if they agree on some neighbourhood of $x$.

For every finite set $F \subseteq X$, the homeomorphisms fixing $x$ and every point of $F$ realise exactly $2^{\aleph_0}$ different germs at $x$.

## Proof

The [whole group has size continuum](cdh-second-countable-finite-stabiliser.md). To obtain the lower bound, choose a countable dense set $D$ containing $E=F\cup\{x\}$ and a countable local basis $\mathcal B$ of open neighbourhoods of $x$.

Every $U\in\mathcal B$ is [uncountable](cdh-countable-open-discrete.md). Choose distinct points $p_{U,n}\in U\setminus D$ for all pairs $(U,n)\in\mathcal B\times\mathbb N$, one pair at a time. For each $s\subseteq\mathbb N$, put
$$
A_s=D\cup\{p_{U,n}:U\in\mathcal B,\ n\in s\}.
$$
Every neighbourhood of $x$ contains a whole row of these points, so knowing $A_s$ on any such neighbourhood recovers every bit of $s$.

Choose $h_s$ carrying $A_s$ onto $D$. Only countably many restrictions $r=h_s|_E$ occur, since $h_s(E)\subseteq D$. For each restriction choose one representative $g_r$ among the $h_s$. The homeomorphism $g_r^{-1}\circ h_s$ fixes $E$ pointwise. Its germ together with $r$ determines the germ of $h_s$, hence determines $h_s^{-1}(D)=A_s$ on some neighbourhood of $x$. This recovers $s$. Since the countable choice of $r$ contributes at most a countable factor, there must be continuum many germs. $\blacksquare$
