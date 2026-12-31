---
name: 'Ends of rooted subcontinua in hereditarily unicoherent spaces'
kind: general
concerns:
  properties: [continuum-space, fixed-point-property]
status: lean
lean: TopologyByExample.SubcontinuumMaps.Rooted.tip_span
---
## Statement

Let $X$ be a [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) space.
Suppose $X$ is **hereditarily unicoherent**, so the intersection of
any two subcontinua is connected or empty. All subcontinua here
are nonempty. Say $C$ is *spanned* by $a,b$ if it is the smallest
subcontinuum containing $a,b$. Write $[a,b]$ for this subcontinuum
whenever $a,b$ lie together in some subcontinuum.

For $a\in C$, call a proper subcontinuum $P$ of $C$ containing $a$
a *part at $a$*. Say $C$ is *rooted at $a$* if no two such parts
cover $C$. Write
$$
 R(C,P)=\overline{C\setminus P},\qquad
 T(a,C)=\bigcap_{P\text{ a part at }a}R(C,P).
$$
For nondegenerate rooted $C$, call $T(a,C)$ its *end*.

Let $f:X\to X$ be any function. Suppose every subcontinuum $H$
meeting $f(H)$ is a union of two proper subcontinua. If $C$ is
nondegenerate and rooted at $a$, and $T(a,C)$ meets its image,
then $C=[a,b]$ for every $b\in T(a,C)$.

## Proof

*Spans and remainders.* The intersection of all subcontinua
containing two given points, if the family is nonempty, is connected by hereditary unicoherence for
finite intersections and [compactness](directed-intersection-subcontinua.md)
for the full intersection. This proves existence of each span.
A span $[a,b]$ is rooted at either endpoint since every part
there misses the other endpoint.

For $C$ rooted at $a$, the union of two parts at $a$ is again
a part. Each $R(C,P)$ is connected. In fact, a separation of this
remainder into closed sets $A,B$ would give two parts $P\cup A$
and $P\cup B$ covering $C$. Both are proper since $C\setminus P$
is dense in the remainder. Both are connected, since any separation
of $P\cup A$ would have one closed side missing $P$ and hence
also $B$, separating $C$. The same argument applies to $P\cup B$.
Thus each remainder is a subcontinuum and meets $P$ by
connectedness of $C$. For nondegenerate $C$ these remainders form
a nonempty downward directed family, so
$T=T(a,C)$ is a subcontinuum.

*Parts meeting the end.* Suppose $x\in P\cap T$. For any other
part $Q$, set $J=P\cup Q$. The subcontinuum $P\cup R(C,J)$
contains $a$ and together with $J$ covers $C$. Rootedness gives
$C=P\cup R(C,J)$, so $R(C,P)\subseteq R(C,J)\subseteq R(C,Q)$.
Hence $R(C,P)=T$.

Now $T$ meets its image, so write $T=A\cup B$ with $A,B$ proper
subcontinua of $T$, labelling them so $x\in A$. Then $P\cup A$
is a part, since otherwise $T=R(C,P)\subseteq A$. But
$C=(P\cup A)\cup B$ implies $T\subseteq R(C,P\cup A)\subseteq B$,
another contradiction. Thus every part misses $T$.

For $b\in T$, a proper inclusion $[a,b]\subsetneq C$ would give
a part meeting $T$. Hence $C=[a,b]$. $\blacksquare$
