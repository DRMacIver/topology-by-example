---
name: Separating first coordinates at intersections of planar sets
kind: general
concerns: {properties: [compact]}
status: lean
lean: TopologyByExample.FixedPointIndex.ChartStrip.separate_plane
---
## Statement

Let $X$ be a [compact](../properties/compact.md) metric space,
$g$ a homeomorphism of $X$, and
$e\colon\mathbb R\times\mathbb R\times\mathbb R^n\to X$ an open
embedding, where $2+n\ge4$. Write $a(p)=e(p_1,p_2,0)$ for the
parametrisation of the coordinate plane.

Suppose $C\subseteq\mathbb R^2$ and $K\subseteq a(\mathbb R^2)$
are compact. Given an open set $O$ containing $g(K)\cap a(C)$, a
continuous $b\colon X\to\mathbb R$ and $\varepsilon>0$, there is
an isotopy $P_t$ of $X$ from the identity such that
$$
x\in K,\quad p\in C,\quad P_1g(x)=a(p)
\quad\Longrightarrow\quad b(x)\ne p_1.
$$
It fixes the complement of $O$ and moves each point by less than
$\varepsilon$ at every time. Both $P_t(y)$ and $P_t^{-1}(y)$ are
continuous in $(t,y)$.

## Proof

Choose a compact $Q\subseteq a^{-1}(O)$ with
$C\cap a^{-1}(g(K))\subseteq\operatorname{int}Q$. The compact
sets $g(K)$ and $a(C\setminus\operatorname{int}Q)$ are disjoint.
We first move $g(K)$ by an isotopy $H_t$ fixing the complement
of $O$, small enough to preserve this disjointness and with
displacement less than $\varepsilon/2$.

Take finite square grids covering $Q$ with mesh tending to zero,
all contained in $a^{-1}(O)$. We can choose $H_t$ so that $H_1g(K)$
misses the images under $a$ of all grid edges. Indeed, in the
[complete metric of isotopies](manifold-small-isotopy-match.md)
fixing the complement of $O$, missing one grid's edges at the
endpoint is open by compactness. It is dense since, for any given
isotopy $D_t$, we can [move the edges off the planar set](manifold-lines-off-plane.md)
$D_1g(K)$ in the chart $D_1g\circ e$ by an arbitrarily small
isotopy $E_t$ fixing the complement of $O$. Replace $D_t$ by
$E_t^{-1}D_t$, which is arbitrarily close to $D_t$ in both
directions by uniform continuity. Apply Baire's theorem near the
stationary isotopy.

Write $h=H_1g$. The compact set $J=Q\cap a^{-1}(h(K))$ admits
arbitrarily fine covers by disjoint open squares, using the
interiors of the grid squares. Its compact part $L=J\cap C$ is
contained in $\operatorname{int}Q$. Apply the
[planar square motion](planar-square-motion.md) with prescribed
function $b\circ h^{-1}\circ a$. This gives an arbitrarily small
planar isotopy $F_t$ fixing the complement of $\operatorname{int}Q$.
For $q\in J$, equality of the first coordinate of $F_1(q)$ with
$b(h^{-1}(a(q)))$ forces $q\notin L$ and $F_1(q)=q$.

Extend $F_t$ to $G_t$ on $X$ by using
$(p,w)\mapsto(F_{tc(w)}(p),w)$ in the chart. Choose a small closed
ball $B$ about zero with $e(Q\times B)\subseteq O$, and a continuous
$c\colon\mathbb R^n\to[0,1]$ equal to one at zero and vanishing
outside $B$. The extension is the identity off a compact subset of
the chart. By uniform continuity on $Q\times B$ we can require
displacement less than $\varepsilon/2$.

Set $P_t=G_tH_t$. Suppose $G_1h(x)=a(p)$ with $x\in K$ and $p\in C$.
Then $h(x)=a(q)$ where $q=F_1^{-1}(p)$. If $q\notin Q$, then $q=p$,
contradicting the disjointness preserved in the first step. Thus
$q\in J$. If $p_1=b(x)$, the planar motion forces $q\notin L$
and $q=p$, contradicting $p\in C$. $\blacksquare$
