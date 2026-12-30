---
name: Detecting closure in four real coordinates
status: lean
lean: TopologyByExample.ChartDiagonal.closure_test
order: 1
---
## Statement

Fix a homeomorphism $\sigma:\mathbb R\to(0,1)$ and put
$$
P_i(p,t)=\left(c(p),z_i(p),(1-z_i(p))\sigma(t+g_i(p))\right),
$$
using $0$ in the last coordinate off $U_i\times\mathbb R$.
Each $P_i:X\to\mathbb R^4$ is continuous. For every $B\subseteq X$
and all sufficiently late $i$,
$$\overline B=P_i^{-1}\bigl(\overline{P_i(B)}\bigr).$$

## Proof

On the chart $U_i\times\mathbb R$ continuity follows from the
coordinate formula. At any other point the absolute value of the
last coordinate is bounded by $1-z_i$, which vanishes there.
This proves continuity everywhere and the forward inclusion.

Choose $D\subseteq B$ countable with $c_X(B)\subseteq\overline{c_X(D)}$
by lifting a countable dense subset of the image. Take $i$ late
enough for the [closure condition](../../../theorems/twisted-ray-translations.md)
on all rays outside $U_i$. Suppose $P_i(p,t)\in\overline{P_i(B)}$.

*Outside the chart.* Projection to the first two coordinates gives
$c(p)\in\overline{c_X(B)}=\overline{c_X(D)}$. The closure condition
puts $(p,t)$ in $\overline D\subseteq\overline B$.

*Inside the chart.* Restrict to the open region where the third
coordinate is less than $1$. There only points of the chart contribute.
Dividing the last coordinate by $1-z_i$ and applying $\sigma^{-1}$
recovers the translated coordinate continuously on the image.
Thus $P_i$ embeds the chart, giving $(p,t)\in\overline B$. $\blacksquare$
