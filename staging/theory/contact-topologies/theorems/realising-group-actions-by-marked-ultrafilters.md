---
name: 'A marked ultrafilter makes the homeomorphisms of a refinement come from a group action'
kind: general
concerns:
  properties: [connected]
status: lean
lean: TopologyByExample.ContactRigid.realisation
---
## Statement

Let a group $G$ act transitively on $X$, let $D\subseteq X$, and let $R$ be an
equivalence relation on $X$ preserved by $G$. Suppose that for each $g\ne1$
there are only finitely many $x\in D$ with $gx\mathrel R x$. Let
$c=(t,m):X\to\{0,1,2\}^2$ be [rich](rich-colourings.md) on $D$, and give $X$
the [coarse topology](rich-colouring-closures.md) of $c$. Suppose that

* any two points not related by $R$ have disjoint open neighbourhoods, and
* for any $x\ne y$ there is an open $U\ni x$ with
  $y\notin\operatorname{int}\overline U$.

Let $p$ be an ultrafilter on $X$ converging to a point $z$ such that every
closed set in $p$ has nonempty interior, and $\{m=1\}\in p$. Let $F\ni p$
be a set of free ultrafilters on $X$ with the following properties.

* Every member of $F$ converges to some point.
* If $q\in F$ and $g\in G$, then $g_*q\in F$.
* Every $q\in F$ other than $p$ contains $\{m=0\}$.
* Let $q\in F$, and suppose some $B\in q$ belongs to no other member of $F$.
  If $q=h_*p$ for some map $h:X\to X$, then $q=g_*p$ for some $g\in G$.

Then the [refinement of $X$ by $F$](ultrafilter-refinement-closures.md) has
the following properties.

* It is connected.
* Every $g\in G$ acts continuously.
* For every homeomorphism $e$ there is $g\in G$ with $e(x)=gx$ for all
  $x\in X$.
* The closures of any two nonempty open sets have infinitely many common
  points in $D$.
* The set $\{m\ne2\}$ is open.

## Proof

"Coarse" refers to the coarse topology, and $X_F$ is the refinement. A
nonempty coarse open set $U$ contains $gz$ for some $g\in G$. The
ultrafilter $g_*p\in F$ converges to $gz$ in the coarse topology, so
$U\in g_*p$. Hence
[closures of open sets are kept in the refinement](ultrafilter-refinement-closures.md).
By the facts proved there, members of $F$ converge in $X_F$ and $G$ acts on
$X_F$ by homeomorphisms.

*Closures of open sets, connectedness, and $\{m\ne2\}$.* Two nonempty open
sets of $X_F$ contain nonempty sets $V\cap S$ and $V'\cap S'$ with $V,V'$
coarse open and $S,S'$ large. The closures of these are the coarse closures
of $V$ and $V'$, which have
[infinitely many common points in $D$](rich-colouring-closures.md). In
particular $X_F$ is not the union of two disjoint nonempty open sets, since
these would also be closed. The set $\{m\ne2\}$ belongs to $p$ and to all
other members of $F$, so it is large and hence open.

Let $e$ be a homeomorphism of $X_F$.

*Claim 1: if a free ultrafilter $r$ converges in $X_F$ and $B\in r$, then
$B$ belongs to some member of $F$.* Let $x$ be a limit of $r$. If $B$
belongs to no member of $F$, then $\{x\}\cup(X\setminus B)$ is large, hence
an open neighbourhood of $x$, hence in $r$. Its intersection with $B$ has at
most one point, which is impossible since $r$ is free.

*Claim 2: if $q\in F$ and $A\in q$ belongs to no other member of $F$, then
$e_*q\in F$, and $e(A)$ belongs to no other member of $F$.* Let $r\in F$
with $e(A)\in r$. The ultrafilter $e^{-1}_*r$ is free, converges in $X_F$,
and contains $A$. For each $S\in e^{-1}_*r$ some member of $F$ contains
$A\cap S$, by Claim 1. That member is $q$, so $S\in q$. Hence
$e^{-1}_*r=q$ and $r=e_*q$. By Claim 1 for the free convergent ultrafilter
$e_*q$, some $r\in F$ does contain $e(A)$.

*Claim 3: if $f:X\to X$ is injective and $f_*p=p$, then
$\{x:f(x)=x\}\in p$.* By Zorn's lemma let $S\subseteq X$ be maximal with
$S\cap f(S)=\emptyset$. Then $f^{-1}(S)$ is disjoint from $S$. Since
$f_*p=p$, the sets $S$ and $f^{-1}(S)$ are both in $p$ or both not, so
neither is. As $f^{-1}(f(S))=S$, also $f(S)\notin p$. Hence the complement
of $S\cup f^{-1}(S)\cup f(S)$ belongs to $p$. A point $x$ of it with
$f(x)\ne x$ could be added to $S$, against maximality.

For $g\in G$ let $E_g$ be the coarse closure of $\{x:e(x)=gx\}$.

*Claim 4: each $x\in X$ lies in some $E_g$ with nonempty coarse interior.*
Write $x=az$ with $a\in G$, and let $k(y)=e(ay)$, a homeomorphism of $X_F$.
The set $\{m=1\}$ belongs to $p$ and to no other member of $F$. By Claim 2,
$k_*p\in F$, and $k(\{m=1\})$ belongs to $k_*p$ and to no other member of
$F$. By assumption $k_*p=b_*p$ for some $b\in G$. Claim 3 for
$y\mapsto b^{-1}k(y)$ gives $k(y)=by$ for all $y$ in some set of $p$. Put
$g=ba^{-1}$. Then $e(ay)=g(ay)$ for these $y$, so $W=a^{-1}E_g$ belongs to
$p$. It is coarse closed, so it contains the limit $z$ and has nonempty
interior. Hence $x=az\in E_g$, and $E_g=aW$ has nonempty interior.

*Claim 5: if $U$ is coarse open and $e(x)\in U$, then $x$ has a coarse open
neighbourhood $W$ with $gy\in\overline U$ for all $g\in G$ and
$y\in W\cap E_g$.* Here the closure is coarse. Since $e^{-1}(U)$ is open in
$X_F$, it contains a set $W\cap S\ni x$ with $W$ coarse open and $S$ large.
Let $y\in W\cap E_g$ and let $V$ be a coarse open neighbourhood of $gy$.
There is $s\in W\cap g^{-1}V$ with $e(s)=gs\in V$. The set $e^{-1}(V)$ is a
neighbourhood of $s$ in $X_F$, and $s$ lies in the closure of $W\cap S$ in
$X_F$, which is the coarse closure of $W$. So some $s'\in W\cap S$ has
$e(s')\in V$. Then $e(s')\in U\cap V$.

*Claim 6: if $x\in E_g$, then $e(x)\mathrel R gx$.* Otherwise $e(x)$ and
$gx$ have disjoint coarse open neighbourhoods $U$ and $V$. Claim 5 gives
$gx\in\overline U$, a contradiction.

*Claim 7: some $E_g$ is all of $X$.* Suppose $E_g$ and $E_h$ both have
nonempty interior. The closures of these interiors have infinitely many
common points $y\in D$, all in $E_g\cap E_h$. By Claim 6,
$gy\mathrel R e(y)\mathrel R hy$, hence $h^{-1}gy\mathrel R y$. So
$h^{-1}g=1$. Thus the element $g$ in Claim 4 is the same for every $x$.

*Conclusion.* Take $g$ with $E_g=X$ and suppose $e(x)\ne gx$ for some $x$.
There is a coarse open $U\ni e(x)$ with
$gx\notin\operatorname{int}\overline U$. Claim 5 gives a coarse open
$W\ni x$ with $gW\subseteq\overline U$. As $gW$ is an open neighbourhood of
$gx$, this is a contradiction. $\blacksquare$

If the coarse topology is Hausdorff, then equality satisfies both separation
assumptions. For the second, disjoint open neighbourhoods $U\ni x$ and
$V\ni y$ give $y\notin\overline U$.
