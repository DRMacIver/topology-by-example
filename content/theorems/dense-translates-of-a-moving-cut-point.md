---
name: An open set crossed densely by translates of a cut point
kind: general
concerns:
  properties: [has-cut-point, locally-connected, nowhere-locally-compact, abelian-homeomorphism-group, finitely-many-orbits]
status: lean
lean: TopologyByExample.OrbitIntervals.exists_interval
---
## Statement

Suppose $X$ is [locally connected](../properties/locally-connected.md)
and [nowhere locally compact](../properties/nowhere-locally-compact.md)
and its [homeomorphism group is abelian](../properties/abelian-homeomorphism-group.md)
with [finitely many orbits](../properties/finitely-many-orbits.md).
If some homeomorphism moves a [cut point](../properties/has-cut-point.md)
$p$, there are a point $b$ and a nonempty open set $D$ such that

* each point of $\overline D$ has finite closure, and
* a dense subset of $D$ consists of translates of $p$ belonging to
  every connected set containing $p$ and $b$.

## Proof

Write $O$ for the orbit of $p$. Choose open sets $L,R$ representing a
separation of $X\setminus\{p\}$. Neither contains $p$. Otherwise they
would cover $X$ and connectedness would make their intersection the
open singleton $\{p\}$. No nonempty finite set is open, by nowhere
local compactness. Each side together with $p$ is
[connected](cut-point-space-torsion-implies-not-finitely-many-orbits.md).

**Both sides meet the orbit.** Suppose a side misses $O$. Let $E$ be
the union of its translates by homeomorphisms fixing $p$. This union
is clopen in the punctured space, being a union of components there,
and it misses $O$. If $g$ moves $p$, then $g(E\cup\{p\})$ is connected,
misses $p$ and contains $gp$ outside $E$, so $gE$ misses $E$.

Any $h$ fixing $p$ preserves $E$. Acting by $h$ on $E$ and by the
identity elsewhere gives a homeomorphism by pasting on the closed
sets $E\cup\{p\}$ and $X\setminus E$. It commutes with $g$ and fixes
$gE$ pointwise. Thus $h$ fixes $E$ pointwise. Now $E$ meets each orbit
at most once, making it a nonempty finite open set, a contradiction.
The same argument applies to each component of the punctured space,
so each meets $O$. A homeomorphism fixing $p$ fixes $O$ pointwise by
commutativity and therefore preserves each component and both sides.

**Choosing the interval.** Call $t$ positive if $tp\in R$ and
$t^{-1}p\in L$. Choose $g,h$ with $gp\in L$ and $hp\in R$. If neither
$h$ nor $g^{-1}$ is positive, then $h^{-1}p\in R$ and $g^{-1}p\in L$.
The connected set $h^{-1}(L\cup\{p\})$ misses $p$ and lies in $R$.
Similarly $g^{-1}(R\cup\{p\})\subseteq L$, so $h^{-1}g$ is positive.

For positive $t$ we have $t(R\cup\{p\})\subseteq R$ and
$t^{-1}(L\cup\{p\})\subseteq L$ by connectedness. Thus $R,tL$ are
open sets covering $X$ and $D(t)=R\cap tL$ is nonempty. Its closure
lies in $D(t)\cup\{p,tp\}$. Choose $t$ for which $D(t)$ meets as few
orbits as possible and put $D=D(t)$, $b=tp$. A homeomorphism fixing
$p$ preserves $D$ and fixes its boundary pointwise. Pasting again,
this time using $tD\cap D=\varnothing$, shows it fixes $D$ pointwise.

**Separating points.** If $hp\in R$ and $x,hx\in tL$, then $h$ is
positive. Otherwise $h^{-1}p\in R$, so $h(L\cup\{p\})\subseteq R$,
contradicting $h(t^{-1}x)=t^{-1}hx\in L$. In particular if $hp\in D$,
take $x=p$. Then $p\in hL$ and $tp\in hR$, since the connected set
$t(R\cup\{p\})$ misses $hp$ and contains $thp=htp\in hR$.
Thus $hp$ separates $p$ from $tp$, and $hL\subseteq tL$.

Now take distinct $x,hx\in D$. We have $hp\ne p$, since otherwise
$h$ would fix $D$ pointwise. If both $hp$ and $h^{-1}p$ lay in $L$,
the connected set $h(R\cup\{p\})$ would miss $p$ and lie in $L$,
contrary to $hx\in R$. Interchanging the two points and replacing $h$
by $h^{-1}$ if necessary, we may assume $hp\in R$, hence $h$ positive.
The connected set
$t(L\cup\{p\})$ meets $hL$ at $p$ and $hR$ at $hx$, so contains
$hp$. We cannot have $hp=tp$, since $t^{-1}h$ would fix $x$ and
$tx\in tR$. Hence $hp\in D$ and $D(h)\subseteq D$. By minimality,
$D(h)$ meets the orbit of $x$. Choose $k$ with $kx\in D(h)$. Then
$kx\in hL$ and $khx=hkx\in hR$. Pulling back gives a separation
of $x,hx$ by a translate of $p$.

It follows that a nonempty connected open subset of $D$ missing $O$
would be finite. Local connectedness now gives density of $O\cap D$
in $D$. Finally a point closure cannot meet both open sides of a cut.
Its intersection with $D$ therefore contains at most one point per
orbit. For points in $\overline D$ only $p,tp$ can occur outside $D$,
which proves finiteness. $\blacksquare$
