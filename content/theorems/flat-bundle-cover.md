---
name: A covering of a flat bundle from an extension of groups
kind: general
concerns:
  properties: [aspherical, finite-fundamental-group, cw-complex]
status: lean
lean: TopologyByExample.FlatBundle.extensionCover
---
## Statement

Let $p\colon U\to X$ and $q\colon V\to F$ be quotient coverings
by groups $\Gamma$ and $N$, respectively. Here a *quotient covering*
is an orbit projection for an action by homeomorphisms in which each
point has a neighbourhood disjoint from all its nonidentity translates.

Suppose $\Gamma$ also acts on $F$ by homeomorphisms. Let $G$ act on
$U\times V$ by homeomorphisms, with homomorphisms
$$
N\xrightarrow{i}G\xrightarrow{r}\Gamma
$$
such that $r$ is surjective and $\operatorname{im}i=\ker r$.
Write $Q(u,v)=(u,q(v))$. Suppose
$$
Q(gz)=r(g)Q(z),\qquad i(a)(u,v)=(u,av),
$$
where $\Gamma$ acts diagonally on $U\times F$.
Then
$$
U\times V\longrightarrow (U\times F)/\Gamma,\qquad
z\longmapsto [Q(z)]
$$
is a quotient covering by $G$.

## Proof

The map is continuous, open and onto, since both $Q$ and the orbit
projection are. Its fibres contain the $G$-orbits by equivariance.

Conversely, if $Q(z)=\gamma Q(w)$, take $g$ with $r(g)=\gamma$.
The points $z$ and $gw$ agree in the first factor and their second
coordinates have equal images under $q$. Thus $z=i(a)gw$ for some
$a\in N$. This proves that every fibre is a single orbit.

Choose neighbourhoods $S$ of $u$ and $T$ of $v$ disjoint from
their nonidentity translates under the two covering actions. If
$g(S\times T)$ meets $S\times T$, then $r(g)S$ meets $S$, so
$r(g)=1$. Now $g=i(a)$ and $aT$ meets $T$, so $a=1$. This proves
the neighbourhood condition. $\blacksquare$
