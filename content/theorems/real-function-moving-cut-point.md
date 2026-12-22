---
name: A real function separating a moving cut point from a translate
kind: general
concerns:
  properties: [has-cut-point, has-isolated-point, finitely-many-orbits, abelian-homeomorphism-group, strongly-connected]
status: lean
lean: TopologyByExample.OrbitIntervals.exists_real_of_moved
---
## Statement

Suppose $X$ has [no isolated points](../properties/has-isolated-point.md)
and its [homeomorphism group is abelian](../properties/abelian-homeomorphism-group.md)
with [finitely many orbits](../properties/finitely-many-orbits.md).
If some homeomorphism moves a [cut point](../properties/has-cut-point.md) $p$,
there are a homeomorphism $t$ of $X$ and a continuous function
$f\colon X\to\mathbb R$ with $f(p)=0$ and $f(tp)=1$.

## Proof

We construct nested translates of one side of the cut, indexed by
the dyadic rationals in $[0,1]$.

Write $G$ for the homeomorphism group and $O=Gp$. Fix $g\in G$
with $gp\ne p$. Choose a separation $X\setminus\{p\}=L\cup R$.
The sides are open in $X$. Indeed, if either open representative
contained $p$, the representatives would cover $X$ and intersect by
connectedness, making $\{p\}$ open. Each side together with $p$ is
[connected](cut-point-space-torsion-implies-not-finitely-many-orbits.md).

*Preserving the sides.* For any relatively clopen subset $A$ of
$X\setminus\{p\}$ missing $O$, every $k\in G$ moving $p$ satisfies
$kA\cap A=\emptyset$. Indeed, $k(A\cup\{p\})$ is connected, misses
$p$ and contains $kp$ outside $A$.

Let $hp=p$. By commutativity $h$ fixes $O$ pointwise, so
$D=L\cap h^{-1}R$ misses $O$. The sets $D,hD$ are disjoint and
clopen off $p$. Exchange them by $h$ and $h^{-1}$ respectively, fixing
all remaining points. This involution is continuous since the three
formulas agree at the only possible boundary point $p$. It fixes
$gD$ pointwise, since $g$ and $h^{-1}g$ both move $p$ and so take $D$
disjointly off itself. Commutation with $g$ makes the involution fix
$D$ pointwise as well. Thus $D=\emptyset$. Applying this also to
$h^{-1}$ gives $hL=L$, hence $hR=R$.

*Finding translates on both sides.* Every nonempty open set contains
distinct points in the same orbit. Otherwise the set would be finite.
In a minimal nonempty open subset any two points are topologically
indistinguishable, so transposing them gives a homeomorphism. Such a
subset must therefore be an isolated singleton.

Suppose $L$ misses $O$. If $x,hx\in L$ then $hp=p$, so $h$ preserves
$L$. Acting by $h$ on $L$ and by the identity elsewhere gives a
homeomorphism, by pasting at $p$ for this map and its inverse. It fixes
$gL$ pointwise and commutes with $g$, hence fixes $L$ pointwise.
This contradicts the preceding paragraph. Exchanging $L$ and $R$
gives the same conclusion for $R$.

*Subdividing an interval.* Call $t\in G$ positive if $tp\in R$
and $t^{-1}p\in L$. Choose $a,b\in G$ with $ap\in L$ and $bp\in R$.
If neither $b$ nor $a^{-1}$ is positive, then $b^{-1}p\in R$ and
$a^{-1}p\in L$. By connectedness $b^{-1}(L\cup\{p\})$ lies in $R$
and $a^{-1}(R\cup\{p\})$ lies in $L$, so $b^{-1}a$ is positive.

For any positive $t$, connectedness gives
$$
 t(R\cup\{p\})\subseteq R,\qquad L\cup\{p\}\subseteq tL.
$$
The open sets $R,tL$ cover $X$, so $I=R\cap tL$ is nonempty.
Its boundary lies in $\{p,tp\}$ and $tI$ misses $I$. Each $h$ fixing
$p$ preserves $I$ by commutativity and fixes its boundary. Again paste
$h$ on $I$ with the identity elsewhere. Commutation with $t$ shows
that $h$ fixes $I$ pointwise.

Choose distinct $x,hx\in I$. Then $hp\ne p$. If $hp,h^{-1}p$ both
lay in $L$, the connected set $h(R\cup\{p\})$ would lie in $L$,
contrary to $hx\in R$. Exchanging $x,hx$ and replacing $h$ by
$h^{-1}$ if necessary, assume $hp\in R$. Whenever $kp\in R$ and
$y,ky\in tL$, $k$ is positive. Otherwise $k^{-1}p\in R$ gives
$k(L\cup\{p\})\subseteq R$, contradicting $kt^{-1}y=t^{-1}ky\in L$.
In particular $h$ is positive.

Put $k=t^{-1}h$. Since $x\in R$ and $kx\in L$, $k$ neither fixes $p$
nor is positive. But $x,kx\in tL$, so the preceding test forces
$kp\in L$. Thus $hp\in I$. The connected set $t(R\cup\{p\})$
misses $hp$ and meets $hR$ at $thp=htp$. Hence $tp\in hR$.
This makes $h^{-1}t$ positive too.

*The function.* Start with $U_0=L$ and $U_1=tL$. For adjacent
dyadics $r<s$ at any stage, $U_r=aL$, $U_s=bL$ with $a^{-1}b$
positive. Split $a^{-1}b$ as above, choosing $h$ with $h$ and
$h^{-1}a^{-1}b$ positive. Set $U_{(r+s)/2}=ahL$. Since
$\overline L\subseteq L\cup\{p\}$, we have
$\overline{U_r}\subseteq U_s$ for all dyadics $r<s$.
Also $p\in U_s$ whenever $s>0$ and $tp\notin U_1$.

For dyadics $r$ in $[0,1]$ put
$$
 f(z)=\inf\bigl(\{r:z\in U_r\}\cup\{1\}\bigr).
$$
Then $f(p)=0$ and $f(tp)=1$. For $0<c\le 1$ the set $\{f<c\}$
is the union of the $U_r$ for $r<c$. For $0\le c<1$ the set
$\{f>c\}$ is the union of $X\setminus\overline{U_r}$ for $r>c$.
Indeed, if $f(z)>c$, choose dyadics $c<r<s<f(z)$, so that
$z\notin U_s$ and hence $z\notin\overline{U_r}$. Conversely, a point
outside $\overline{U_r}$ has value at least $r$. This proves continuity.
$\blacksquare$
