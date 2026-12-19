---
name: Effros's open mapping theorem for Polish group actions
kind: general
status: lean
lean: TopologyByExample.PolishGroup.isOpenMap_orbit
concerns:
  properties: [polish, admits-topological-group-structure, metrizable, baire]
---
## Statement

Suppose a [Polish](../properties/polish.md) topological group $G$ acts
continuously and transitively on a [metrizable](../properties/metrizable.md)
[Baire space](../properties/baire.md) $X$. For each $x\in X$ the orbit
map $g\mapsto gx$ is open.

## Proof

*Local density.* Write $Vx=\{gx:g\in V\}$ for $V\subseteq G$ and
$D_x(V)=\operatorname{int}\overline{Vx}$. We first show that
$Vx\subseteq D_x(V)$ whenever $V$ is open.

Fix $g\in V$ and choose an open identity neighbourhood $W$ with
$gW^{-1}W\subseteq V$. The left translates of $W$ by a countable dense
subset of $G$ cover $G$, since each $hW^{-1}$ is open and nonempty.
By transitivity the corresponding translates of $Wx$ cover $X$. Each
group element acts by a homeomorphism, so the Baire property gives
$D_x(W)\ne\varnothing$. Choose $w\in W$ with $wx\in D_x(W)$.
Then $gw^{-1}D_x(W)$ is an open neighbourhood of $gx$ contained in
$\overline{Vx}$.

*Reaching a nearby point.* Fix a complete compatible metric on $G$ and
a compatible metric on $X$. Given an open identity neighbourhood $U$,
choose $r>0$ so that $q^{-1}p\in U$ whenever $p,q$ are at distance at
most $r$ from the identity. Put $\varepsilon_n=r/2^{n+1}$ and take
$y\in D_x(B(1,\varepsilon_0))$, an open neighbourhood of $x$.

Starting with $p_0=q_0=1$, maintain
$$
q_n y\in D_x(B(p_n,\varepsilon_n)).
$$
By local density $D_y(B(q_n,\varepsilon_n))$ is an open neighbourhood
of $q_n y$. Choose $p_{n+1}\in B(p_n,\varepsilon_n)$ with
$p_{n+1}x$ in this neighbourhood. In turn
$D_x(B(p_{n+1},\varepsilon_{n+1}))$ is an open neighbourhood of
$p_{n+1}x$. Choose $q_{n+1}\in B(q_n,\varepsilon_n)$ with
$q_{n+1}y$ in this last neighbourhood and at distance less than
$2^{-n}$ from $p_{n+1}x$. Both choices use the defining closure
condition for $D$.

The two sequences in $G$ are Cauchy since the step bounds sum to $r$.
Their limits $p,q$ are at distance at most $r$ from the identity.
Continuity gives $px=qy$, so $y=q^{-1}px\in Ux$. Thus $Ux$ is a
neighbourhood of $x$. For arbitrary open $V$ and $g\in V$ apply this
to $U=Vg^{-1}$ at $gx$. It follows that $Vx$ is open. $\blacksquare$
