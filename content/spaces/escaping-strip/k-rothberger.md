---
value: true
status: lean
lean: TopologyByExample.Escaping.Base.kRothberger
lean_proof: TopologyByExample.Escaping.Base.kRothberger (TopologyByExample.Escaping.auxiliary required_pos_diamond)
---
Let $(\mathcal U_m)$ be a sequence of $k$-covers and choose
$0<r_m<1$ increasing to $1$. For $U\in\mathcal U_m$ write
$$
C_m(U)=\{j\in I:(j,s)\notin U\text{ for all }s>r_m\}.
$$
We apply the [fourth property of the auxiliary space](results/auxiliary-space.md)
to the families $\{C_m(U):U\in\mathcal U_m\}$.

Fix $m$ and a finite set $F\subseteq I$, enlarging $F$ to be
nonempty if necessary. The set $B=\bigcup_{i\in F}G_i$ is nonempty,
countable and closed in $Y$. Choose $r_m<s<1$ avoiding all the
forbidden heights over $B$. As $B$ is
[compact in $Y'$](results/cocompact.md), some $U\in\mathcal U_m$
contains the compact set $B\times\{s\}$. Thus $C_m(U)$ misses $B$.
A basic neighbourhood in $U$ of any point of this section contains
a point above $r_m$ in every fibre outside a compact subset of $Y$.
This compact subset is covered by finitely many $D_i$, giving the
required finite cover of $C_m(U)$.

We can therefore choose $U_m\in\mathcal U_m$ so that for each
finite $F$, arbitrarily late $C_m(U_m)$ miss $\bigcup_{i\in F}G_i$.
Given a compact $K\subseteq X$, its projection is
[countable](results/compact-projections.md) and
[closed in $Y$](results/cocompact.md), hence covered by such a
finite union by the second property of $Y$. The open sets of
points below $r_m$ increase to $X$, so we may take $m$ witnessing
this avoidance with $K$ entirely below $r_m$. In each fibre meeting
$K$, the set $U_m$ contains a point above $r_m$ and thus every
lower point. Hence $K\subseteq U_m$. $\blacksquare$
