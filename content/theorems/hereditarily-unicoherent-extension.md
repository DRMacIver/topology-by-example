---
name: 'Extending an admissible subcontinuum past a missed end'
kind: general
concerns:
  properties: [continuum-space, fixed-point-property]
status: lean
lean: TopologyByExample.SubcontinuumMaps.Adm.extend
---
## Statement

Let $X$ be a nonempty [continuum](../properties/continuum-space.md)
that is [hereditarily unicoherent](hereditarily-unicoherent-ends.md),
and $f:X\to X$ continuous. Suppose every subcontinuum meeting its
image is a union of two proper subcontinua. Use the notation for
[spans, remainders and ends](hereditarily-unicoherent-ends.md).

If $C$ is nondegenerate and [admissible at $a$](hereditarily-unicoherent-attachment.md)
and its end $T(a,C)$ misses its image, then there is a subcontinuum
$D$ admissible at $a$ with
$$
 C\subsetneq D,\qquad a\notin\overline{D\setminus C}.
$$

## Proof

*Cutting a span.* Suppose $B=[a,b]$ and $P$ is a part of $B$
at $b$. Put $D=R(B,P)$. For every $y\in D\cap P$ we have
$D=[a,y]$. Indeed $D$ is a subcontinuum containing $a,y$, and
$[a,y]\cup P$ must contain $B$, giving the reverse inclusion.
Consequently each part of $D$ at $a$ misses $P$.

Suppose also that a subcontinuum $F$ meets $D\cap P$, with
$b\in f(F)$ and $f(F)\cap D=\varnothing$. Choose
$y\in F\cap D\cap P$. Then $P\cup f(F)$ is a subcontinuum
containing $y,f(y)$ and missing every part of $D$ at $a$.
Thus $D$ is admissible at $a$.

*The new span.* Write $T=T(a,C)$. By the
[attachment lemma](hereditarily-unicoherent-attachment.md),
$f(T)\cap C=\varnothing$ and we can take $t\in C$ such that,
for $b=f(t)$, $B=[a,b]$ contains $C$ properly and
$H=R(B,C)$ contains $t$ but misses $a$. Moreover each
$x\in C\cap H$ satisfies
$$
 [a,x]=C,\qquad [b,x]=H,
$$
the latter by cutting $B$ from the opposite side. Thus
$C\cap H\subseteq T\cap U$ where $U=T(b,H)$. In particular
$t\in U$. It suffices to enlarge $C$ inside $B$, since $a\notin H$.

*If $U$ misses its image*, choose a part $P$ of $H$ at $b$
whose remainder $F=R(H,P)$ misses its image, by compactness as in
the attachment lemma. Then $P\cap C=\varnothing$ since each
$x\in H\cap C$ spans $H$ with $b$. Put $D=R(B,P)$. We have
$$
 C\subseteq D\subseteq C\cup F,\qquad
 \varnothing\ne P\cap F\subseteq P\cap D.
$$
Thus $C\subsetneq D$. Also $t\in U\subseteq F$, so $b\in f(F)$.
If $f(F)$ met $C$, the subcontinuum $C\cup f(F)$ would contain
$B$, implying $H\subseteq f(F)$ in contradiction to
$F\cap f(F)=\varnothing$. Thus $f(F)$ misses $D$, and the
cutting argument gives admissibility of $D$ at $a$.

*If $U$ meets its image*, then $[b,x]=H$ for all $x\in U$
by the [end lemma](hereditarily-unicoherent-ends.md).
The subcontinuum $f(T)$ contains $b$ and misses $C$, so it
misses $U$ as well. Otherwise it would contain $H$ and hence
$t\in C$.

Choose a minimal subcontinuum $L\subseteq U$ containing $t$ and
some $s$ with $f(s)\in U$. Such continua exist since $U$ itself
qualifies. The [intersection of a descending chain](directed-intersection-subcontinua.md)
still qualifies by compactness applied to the closed sets
$L\cap f^{-1}(U)$, so Zorn's lemma applies. Then $s\notin C$,
since $C\cap H\subseteq T$ and $f(T)$ misses $U$.

We have $L=[t,y]$ whenever $y\in L$ and $f(y)\in U$, by
minimality. In particular $L=[t,s]$. Its end $V=T(t,L)$
meets its image. Indeed $f(L)$ contains $[b,f(s)]=H$, so each
$z\in V\subseteq U$ has a preimage $y\in L$. Then $L=[t,y]$
implies $y\in V$.

For every $z\in V$ the end lemma gives $[t,z]=L$. Hence
$D=C\cup L=[a,z]$. To see this, $[a,z]$ meets both $C$ and
$L$ and thus meets their intersection by hereditary unicoherence.
Every point of this intersection spans $C$ with $a$, so
$[a,z]$ contains $C$, in particular $t$, and hence also $L$.
Thus $D$ is rooted at $a$ and each part there misses $V$.
The subcontinuum $V$ itself contains a point and its image,
proving admissibility. Finally $s\in D\setminus C$.
$\blacksquare$
