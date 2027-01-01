---
name: A quasi-metric on the Smyth powerdomain
kind: transfer
operator: smyth-powerdomain
rule: all-implies
property: quasi-metrizable
status: lean
lean: TopologyByExample.SmythPowerdomain.quasiMetrizable
lean_proof: TopologyByExample.SmythPowerdomain.quasiMetrizable h1
---
## Statement

If $X$ is [quasi-metrizable](../properties/quasi-metrizable.md), so is its
[Smyth powerdomain](../operators/smyth-powerdomain.md) $\mathcal P_S(X)$.

## Proof

Let $d$ be a compatible quasi-metric on $X$. For $r>0$ put
$$B_r(K)=\bigcup_{x\in K}\{y:d(x,y)<r\},\qquad
D(K,L)=\inf\{r>0:L\subseteq B_r(K)\}.$$
The open sets $B_r(K)$ increase to $X$ since $K$ is nonempty, so
one of them contains the compact set $L$. Thus $D$ is finite and
nonnegative. Since $K\subseteq B_r(K)$ for every $r>0$, we have $D(K,K)=0$. If $L\subseteq B_r(K)$ and
$M\subseteq B_s(L)$, then $M\subseteq B_{r+s}(K)$ by the triangle
inequality for $d$. Taking infima gives the triangle inequality for $D$.

If $K\subseteq U$ with $U$ open, then $B_r(K)\subseteq U$ for some
$r>0$. Indeed, for each $x\in K$ choose $r_x>0$ with
$B_{2r_x}(\{x\})\subseteq U$. Finitely many of the balls
$B_{r_x}(\{x\})$ cover $K$. Take $r$ to be the least of their radii
and apply the triangle inequality.

Consequently $D(K,L)=0$ implies $L\subseteq K$, since $K$ is saturated.
In particular, vanishing in both directions forces equality. Finally,
$$\square B_{r/2}(K)\subseteq\{L:D(K,L)<r\}\subseteq\square B_r(K).$$
The boxes on the right form a neighbourhood base at $K$ by the preceding
argument. The $D$-balls therefore give the upper Vietoris topology.
$\blacksquare$
