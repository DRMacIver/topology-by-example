---
name: 'Attaching a span at an end disjoint from its image'
kind: general
concerns:
  properties: [continuum-space, fixed-point-property]
status: lean
lean: TopologyByExample.SubcontinuumMaps.Adm.extension
---
## Statement

Let $X$ be a nonempty [continuum](../properties/continuum-space.md)
that is [hereditarily unicoherent](hereditarily-unicoherent-ends.md).
Use the notation $[a,b]$, $R(C,P)$, $T(a,C)$ for
[spans, closed remainders and ends](hereditarily-unicoherent-ends.md).
Let $f:X\to X$ be continuous.

A subcontinuum $C$ is *admissible at $a$* if it is rooted at $a$
and, for each part $P$ at $a$, there is an $x\in C$ such that a
subcontinuum containing both $x$ and $f(x)$ misses $P$.

Suppose $C$ is nondegenerate and admissible at $a$. If its end
$T=T(a,C)$ misses $f(T)$, then $f(T)$ misses $C$. Moreover
there is $t\in C$ such that $B=[a,f(t)]$ satisfies
$$
 f(t)\notin C,\qquad C\subseteq B,\qquad
 t\in C\cap R(B,C),\qquad a\notin R(B,C),
$$
and $[a,x]=C$ for every $x\in C\cap R(B,C)$.

## Proof

*Reaching the image of the end.* We use the following consequence
of hereditary unicoherence. If two subcontinua $P,F$ meet and
another subcontinuum $J$ meets both, then $J$ meets $P\cap F$.
Indeed $J\cap(P\cup F)$ is connected and covered by the two
nonempty closed sets $J\cap P$ and $J\cap F$.

Some part $L$ at $a$ has $R(C,L)$ disjoint from its image.
Otherwise the nonempty compact sets
$R(C,P)\cap f^{-1}(R(C,P))$ have the finite intersection property,
since the parts are closed under finite unions. Their intersection
would witness $T\cap f(T)\ne\varnothing$.

For any part $P\supseteq L$ put $F=R(C,P)$. Thus $F$ misses
$f(F)$. By admissibility choose a subcontinuum $J$ missing $P$
and containing $x,f(x)$ for some $x\in C$. Then $x\in F$, so
$J\cup f(F)$ is a subcontinuum meeting $F$. It misses $P$, since
otherwise it would meet $P\cap F$, which both pieces miss.
It follows that $f(F)$ misses $C=P\cup F$, hence $f(T)$ misses $C$.
Also, for any prescribed part $Q$, taking $P=L\cup Q$ gives a
subcontinuum $J\cup f(F)$ meeting $C$, containing $f(T)$ and
missing $Q$.

*The attaching points.* For each $d\in f(T)$ let $B_d=[a,d]$.
If $C\cap B_d$ were a part at $a$, a subcontinuum meeting $C$
and containing $d$ could miss this intersection by the preceding
paragraph. This contradicts hereditary unicoherence. Therefore
$C\subseteq B_d$.

For any part $Q$ at $a$, choose a subcontinuum $H$ meeting $C$,
containing $d$ and missing $Q$. Then $B_d\subseteq C\cup H$,
so $R(B_d,C)\subseteq H$. This remainder misses every such $Q$,
in particular $\{a\}$. Every $x\in C\cap R(B_d,C)$ therefore
satisfies $[a,x]=C$, and hence $x\in T$.

Fix $d\in f(T)$ and choose $t\in C\cap R(B_d,C)$, possible
because $C$ is a proper part of the span $B_d$. Since $t\in T$,
the subcontinuum $B_{f(t)}\cup f(T)$ contains $a,d$, so
$$
 R(B_d,C)\subseteq R(B_{f(t)},C)\cup f(T).
$$
As $t\in C$ misses $f(T)$, we have $t\in R(B_{f(t)},C)$.
Take $B=B_{f(t)}$. $\blacksquare$
