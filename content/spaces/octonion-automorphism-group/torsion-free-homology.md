---
value: false
status: lean
lean: TopologyByExample.CWGTwo.fifth_torsion
---
We show that $H_5(G_2)$ contains an element of order two. Use
integral singular homology and the [two orbit maps](simply-connected.md)
$P:G_2\to S^6$ and $Q:H\to S^5$. For either map take the open
cover by the inverse images of the complements of the two poles.
With pole $u$ and fibre group $F$, use the sections $n$ off $-u$
and $s$ off $u$. The two pieces retract up to homotopy to $F$ by
taking the fibre coordinate. In the northern chart the overlap is
homotopy equivalent to $S^{m-1}\times F$, where $m$ is the dimension
of the base sphere. Indeed stereographic projection from $u$
identifies the twice punctured base with punctured Euclidean space,
which retracts radially onto the image of the equator.

*The map $Q$ induces an isomorphism in degree five.* For $Q$ the
fibre is $K\cong S^3$, so the two pieces have zero homology in
degrees four and five. The Mayer–Vietoris boundary gives the upper
isomorphism in the commutative square
$$
\begin{array}{ccc}
H_5(H) & \xrightarrow{\ \partial\ } & H_4(S^4\times K)\\
\downarrow Q_* && \downarrow (\mathrm{pr}_1)_*\\
H_5(S^5) & \xrightarrow{\ \partial\ } & H_4(S^4).
\end{array}
$$
The lower map is an isomorphism because the two punctured spheres
are contractible. The square commutes by naturality of the boundary
for the projection of covers. By the
[homology of a product with a sphere](../../theorems/sphere-product-homology.md),
the upper right group is $H_4(K)\oplus H_0(K)\cong\mathbb Z$.
Projection onto $S^4$ has a section, so it gives a surjection between
infinite cyclic groups and hence an isomorphism. Thus $Q_*$ is an
isomorphism as well.

*The transition on the equator of $S^6$.* Put
$t(x)=s(x)^{-1}n(x)\in H$ for $x$ in the equator $S^5$ perpendicular
to $p$. We show that $Q\circ t$, given by $x\mapsto t(x)q$, has
degree $\pm2$. Work in the seven-dimensional space $e^\perp$.
For a nonzero vector $a$ write $R_a$ for reflection in $a^\perp$.
Two choices of orthogonal maps taking $p$ to $x$ are
$$
N(x)=R_{p+x}R_p\quad(x\ne -p),\qquad
S(x)=R_{p-x}\quad(x\ne p).
$$
Indeed $R_{p+x}$ takes $p$ to $-x$ and $R_{p-x}$ takes it to $x$
by the reflection formula. Factor the transition as
$$
s(x)^{-1}n(x)=
\bigl(s(x)^{-1}S(x)\bigr)
\bigl(S(x)^{-1}N(x)\bigr)
\bigl(N(x)^{-1}n(x)\bigr).
$$
The outside factors fix $p$ and extend over their respective
contractible punctured spheres, so on the equator they are homotopic
to constant orthogonal maps fixing $p$. Applied to $q$, the last
constant gives a fixed equatorial unit vector $w$. The first constant
acts on the target by a homeomorphism. It therefore suffices to
compute the degree of
$$
D(x)=S(x)^{-1}N(x)w=w-2\langle x,w\rangle x,
$$
where the formula follows by using $|p\pm x|^2=2$ in the reflections.

*Both hemispheres contribute one.* The map $D$ is constant at $w$
when $\langle x,w\rangle=0$. Let $D_+$ agree with $D$ on the
hemisphere $\langle x,w\rangle\ge 0$ and equal $w$ elsewhere, and
define $D_-$ using the other hemisphere. The degrees add. Indeed
map the two hemispheres by $D$ into separate copies of $S^5$ joined
at $w$. The two retractions of this wedge give $D_+$ and $D_-$.
Folding the copies together gives $D$. On fifth homology the fold
induces the sum of the retractions, since this holds on each
summand and the summands generate. To see generation by Mayer–Vietoris,
enlarge each copy by the other copy minus a point different from $w$.
Each open set retracts onto its own copy, and the intersection
contracts to $w$.

On its nonconstant hemisphere $\langle x,D_+(x)\rangle
=-\langle x,w\rangle\le 0$, and on the other hemisphere the constant
value $w$ cannot equal $x$. Thus $D_+$ has no fixed point. The
normalised straight-line homotopy to $x\mapsto -x$ is defined
everywhere. The antipodal map on $S^5$ is homotopic to the identity
by rotating through $\pi$ in three mutually orthogonal planes.
Consequently $D_+$ and $D_-(x)=D_+(-x)$ both have degree one.
This proves the claimed absolute degree of $Q\circ t$. Since $Q_*$
is an isomorphism, the image of $t_*$ is exactly $2H_5(H)$.

*The relation in the total space.* For $P$ the relevant part of
Mayer–Vietoris is
$$
H_5(S^5\times H)\xrightarrow{\ (i_*,-j_*)\ }
H_5(H)\oplus H_5(H)\longrightarrow H_5(G_2).
$$
In northern coordinates $i(x,h)=h$ and $j(x,h)=t(x)h$.
By the [sphere product formula](../../theorems/sphere-product-homology.md),
$\ker i_*\cong H_0(H)\cong\mathbb Z$, since $H$ is path connected.
The first projection induces a surjection from this kernel onto
$H_5(S^5)$, split by $x\mapsto(x,1)$, whose composite with $i$ is
constant. Thus this axis maps $H_5(S^5)$ isomorphically onto the
kernel. On it $j$ is $t$.
The image of the first arrow therefore meets the second summand in
exactly $0\oplus 2H_5(H)$. By exactness, a generator of that summand
maps to an element of order two in $H_5(G_2)$. $\blacksquare$
