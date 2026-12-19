---
name: Fixed cut points under semiregularity and local path connectedness
kind: implication
hypotheses: [locally-path-connected, semiregular, finitely-many-orbits, abelian-homeomorphism-group, has-cut-point, nowhere-locally-compact]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.OrbitIntervals.fixedPoint_of_semiregular
---
## Statement

Suppose $X$ is [locally path connected](../properties/locally-path-connected.md),
[semiregular](../properties/semiregular.md) and
[nowhere locally compact](../properties/nowhere-locally-compact.md).
Suppose its [homeomorphism group is abelian](../properties/abelian-homeomorphism-group.md)
with [finitely many orbits](../properties/finitely-many-orbits.md).
If $X$ has a [cut point](../properties/has-cut-point.md), it has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Suppose some homeomorphism moves a cut point $p$. The
[interval lemma](dense-translates-of-a-moving-cut-point.md) supplies
a nonempty open set in which the orbit of $p$ is dense. Translate
this set to obtain an open neighbourhood $B$ of $p$ with the same
property. As in the proof of the lemma, choose open sides $L,R$ of
the cut at $p$ and a homeomorphism $t$ with $tp\in R$ and $t^{-1}p\in L$.
By connectedness every neighbourhood of $p$ meets both sides.
In particular $B\cap tL$ meets $R$.

Choose a nonempty open path connected set $E\subseteq B\cap R\cap tL$.
For translates $ap,bp\in E$ we have
$$
bp\in aR \quad\Longleftrightarrow\quad ap\in bL.
$$
Indeed, put $h=a^{-1}b$. By commutativity $h(ap)=bp$.
If $hp\in R$ and $h^{-1}p\in R$, the connected set
$h(L\cup\{p\})$ misses $p$ and lies in $R$. This contradicts
$t^{-1}ap,t^{-1}bp\in L$, since $h$ takes the first to the second.
Similarly $hp,h^{-1}p\in L$ would give $h(R\cup\{p\})\subseteq L$,
contradicting $ap,bp\in R$. This proves the equivalence.

Choose $ap\in E$ and $bp\in E\cap aR$. These choices are possible
by density, since every neighbourhood of a cut point meets both
sides by connectedness. For the same reason
$W=E\cap aR\cap bL$ is nonempty. Join $ap$ to $bp$ by a path in $E$
and let $K$ be its image.

We claim that every open set $U$ containing $K$ contains $W$.
Otherwise choose $x\in W\setminus U$. Cover $K$ by connected open
sets $V\subseteq E\cap U$ with $\operatorname{int}\overline V\subseteq U$,
using semiregularity and local connectedness. Colour each translate
$cp$ in these sets according to whether $x\in cL$ or $x\in cR$.

If one $V$ contains $dp,fp$ with $x\in dR\cap fL$, every translate
in $E\cap dR\cap fL$ separates them by the equivalence above.
Connectedness forces all those translates into $V$. By density
$x\in\operatorname{int}\overline V\subseteq U$, a contradiction.
Thus each $V$ has only one colour. Intersecting members have the
same colour, since their intersection contains a translate.
This contradicts connectedness of $K$, since $ap$ and $bp$ have
opposite colours.

The intersection of all open sets containing $K$ is compact. Indeed,
any open cover has a finite subfamily covering $K$, whose union then
contains the entire intersection. This compact set contains the
nonempty open set $W$, a contradiction. Thus every homeomorphism
fixes every cut point. $\blacksquare$
