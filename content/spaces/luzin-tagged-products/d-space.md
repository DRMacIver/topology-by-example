---
value: true
status: lean
lean: TopologyByExample.QuasiTwins.dSpace
---
The space is [$T_0$](t0.md). For a nonempty directed subset $D$
in the [specialisation order](results/order.md), extend its tail
filter to an ultrafilter. This converges to every $x\in D$ because
each neighbourhood of $x$ contains the tail above $x$. For such an
$x$, choose $t_x<s<1$. Then $\{y:t_y<s\}$ belongs to the ultrafilter.

The [greatest limit](results/greatest-limit.md) $z$ is therefore
an upper bound of $D$. It lies in $\overline D$ since the ultrafilter
contains $D$. Every upper bound $u$ satisfies
$D\subseteq\overline{\{u\}}$, hence also $z\le u$. Thus $z$ is the
supremum of $D$ and lies in its closure. $\blacksquare$
