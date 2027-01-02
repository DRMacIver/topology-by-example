---
name: A Hausdorff refinement with no further homeomorphisms
order: 7
status: lean
lean: TopologyByExample.PeriodicMotion.Space.exists_refinement
---
## Statement

Let $c=(c_1,c_2)$ be a [rich colouring](../index.md) of $X$, let $p\in X$ and let
$S\subseteq X$. Suppose that every neighbourhood of $p$ in the coarse topology contains
all but finitely many points of $S$, and that for each motion $g$ we have
$c_2(gx)=0$ for all but finitely many $x\in S$. There is a topology on $X$, finer than or equal to the
coarse topology, with the following properties.

1. Sets that are open and dense in the coarse topology are dense.
2. The space is Hausdorff and connected.
3. The homeomorphisms of the space are exactly the motions.
4. Any two nonempty open sets have infinitely many points in the intersection of their closures. For each
   motion $g\ne 1$ infinitely many of them are moved by $g$.
5. The set $\{p\}\cup S$ is compact and $\{x:c_2(x)\ne 2\}$ is open.
6. If $S=\varnothing$, then every compact set is finite.

## Proof

An [ultrafilter](../../../glossary/filter-and-ultrafilter.md) $w$ on $X$ is moved by a bijection $f$ of $X$ to
$fw=\{f(A):A\in w\}$. "Coarsely" refers to the coarse topology, whose
[properties](coarse-topology.md) are used throughout, and $\operatorname{cl}_0$ is the
closure in it.

*Step 1: an ultrafilter.* There is a free ultrafilter $u$ on $X$ such that

* $u$ converges coarsely to $p$,
* every coarsely closed set in $u$ has nonempty coarse interior, and
* $\{x:c_2(x)=1\}\in u$, and $\{x:c_2(gx)=0\}\in u$ for every motion $g\ne 1$.

Consider the sets $U\cap D\cap C\cap P_E$, where $U$ is a coarsely open set containing
$p$, $D$ is coarsely open and dense, $C$ is cofinite, $E$ is a finite set of motions and $P_E$ consists of
the $x$ with $c_2(x)=1$ and $c_2(gx)=0$ for $g\in E\setminus\{1\}$. These
sets are closed under finite intersections. They are not empty: $U\cap D$ contains some
$N_F(x)$, and richness gives $y\in C$ with $c_1(gy)=c_1(gx)$ for $g\in F$,
$c_2(y)=1$ and $c_2(gy)=0$ for $g\in(E\cup F)\setminus\{1\}$. Hence they all belong to some ultrafilter $u$.
A coarsely closed set with empty coarse interior has a coarsely open dense complement, which is in $u$.

*Step 2: the topology.* Let $\mathcal F$ consist of the ultrafilters $gu$ and $gv$, where
$g$ is a motion and $v$ is a free ultrafilter with $S\in v$. All
members of $\mathcal F$ are free, and $\mathcal F$ is invariant under motions. Since
$v$ contains all coarse neighbourhoods of $p$, both $gu$ and $gv$ converge
coarsely to $gp$. Call a set *large* if it belongs to every member of $\mathcal F$. Let a set $U$ be
open if every $x\in U$ has a coarsely open set $W$ and a large set $L$ with
$x\in W\cap L\subseteq U$. This is a topology finer than or equal to the coarse one, so it is
Hausdorff. Motions are continuous in it, and every member of $\mathcal F$
still converges to its coarse limit.

*Closures.* If $W$ is coarsely open and $L$ is large, then
$\overline{W\cap L}=\operatorname{cl}_0W$. The inclusion from left to right
holds since the new topology is finer than or equal to the coarse one. Let $x\in\operatorname{cl}_0W$, and let $W'\cap L'$ be a neighbourhood of
$x$ with $W'$ coarsely open and $L'$ large. The set $W\cap W'$ is coarsely open and not empty.
It contains a point $gp$, since motions act transitively, so it belongs to
$gu$. Then $W\cap W'\cap L\cap L'$ also belongs to $gu$ and is not empty.

Taking $L=X$ gives 1. Every nonempty open set contains a nonempty set $W\cap L$ as above, and
its closure contains $\operatorname{cl}_0W$. Hence 4 follows from the same property of the coarse
topology. The space is connected, since two disjoint nonempty open sets with union $X$ would
be closed, and their closures would not meet. This proves 2.

*Step 3: the test set.* Every free ultrafilter containing $\{p\}\cup S$ contains $S$, so it is in
$\mathcal F$ and converges to $p$. Therefore $\{p\}\cup S$ is compact. Each
member of $\mathcal F$ other than $u$ contains $\{c_2=0\}$. For $gu$
with $g\ne 1$ this is part of Step 1. For $gv$ with $S\in v$ it holds since
$c_2(gx)=0$ for all but finitely many $x\in S$. As $u$ contains $\{c_2=1\}$, two conclusions follow. The
set $\{c_2\ne 2\}$ is large and hence open, which completes 5. The set $A=\{c_2=1\}$ belongs to $u$ and to no
other member of $\mathcal F$.

*Step 4: compact sets.* Let $S=\varnothing$, so that $\mathcal F$ consists of the
ultrafilters $gu$. The set $gA$ belongs to $gu$ and to no other member of
$\mathcal F$, by Step 3 and invariance. Suppose that $C$ is an infinite compact set. We find an infinite
set $H\subseteq C$ that belongs to no member of $\mathcal F$. If $C$ belongs to no member, take
$H=C$. If $C\in gu$, then $C\cap gA$ is infinite, since $gu$ is free. Split it into two infinite
sets. One of them does not belong to $gu$. It belongs to no other member of
$\mathcal F$ either, being contained in $gA$. Take it as $H$. The
complement of every subset of $H$ is large, and hence open. So $H$ is closed and discrete. As a closed subset of $C$
it is compact, and hence finite, a contradiction. This proves 6.

*Step 5: two facts about ultrafilters.*

(a) *Let $w$ be a free ultrafilter converging to a point $x$ in the new topology, and let $B\in w$. Then
$B$ belongs to some member of $\mathcal F$.* Otherwise $X\setminus B$ is large, so
$\{x\}\cup(X\setminus B)$ is an open neighbourhood of $x$. It is in $w$, and so
is its intersection $B\cap\{x\}$ with $B$. This is impossible since $w$ is free.

(b) *If $f$ is an injective map $X\to X$ and $w$ is an ultrafilter such that $f^{-1}(B)\in w$ for every
$B\in w$, then $\{x:f(x)=x\}\in w$.* By Zorn's lemma there is a maximal set $Q\subseteq X$ with
$Q\cap f(Q)=\varnothing$. If $Q\in w$, then $Q\cap f^{-1}(Q)\in w$, but
this set is empty. So $Q\notin w$. Since $w$ is an ultrafilter, the hypothesis also shows that
$B\in w$ whenever $f^{-1}(B)\in w$. Applied to $B=Q$ this gives $f^{-1}(Q)\notin w$. Moreover
$f^{-1}(f(Q))=Q$, so $f(Q)\notin w$. If $f(x)\ne x$ and $x$ is in none of $Q$, $f^{-1}(Q)$, $f(Q)$,
then $Q\cup\{x\}$ is also disjoint from its image, contrary to maximality. Hence every
point that is not fixed is in one of these three sets, and the set of fixed points is in $w$.

*Step 6: homeomorphisms move $u$ as motions do.* Let $k$ be a homeomorphism of
$X$. We show that $ku=bu$ for some motion $b$.

First, $ku$ is the only member of $\mathcal F$ that contains $k(A)$. To see this, let
$w\in\mathcal F$ contain $k(A)$. Then $k^{-1}w$ is a free convergent
ultrafilter containing $A$. For each $B\in k^{-1}w$ the set $A\cap B$ belongs to
some member of $\mathcal F$ by (a), and this member is $u$. So
$k^{-1}w\subseteq u$, and these ultrafilters are equal. Thus $w=ku$. Such a $w$ exists by
(a), since $ku$ is a free convergent ultrafilter containing $k(A)$. So
$ku\in\mathcal F$.

Now suppose that $ku=gv$ with $v$ free and $S\in v$. The set $S\cap g^{-1}(k(A))$ is in
$v$ and is infinite. Split it into two infinite sets, and let $H$ be one of them that is not in $v$. Let $v'$ be
a free ultrafilter containing $H$. Then $gv'\in\mathcal F$ contains $k(A)$, so $gv'=ku=gv$ and
$v'=v$, a contradiction. Hence $ku$ has the form $bu$.

*Step 7: every homeomorphism $e$ is a motion.* For a motion $g$ let
$E_g=\operatorname{cl}_0\{x:e(x)=gx\}$.

*For each $x\in X$ there is a motion $g$ such that $x\in E_g$ and $E_g$ has nonempty coarse interior.*
Let $x=ap$ with $a$ a motion. By Step 6 there is a motion $b$ with $(ea)u=bu$. The
injective map $b^{-1}ea$ satisfies the hypothesis of (b) for $u$, so
$\{y:e(ay)=by\}\in u$. Put $g=ba^{-1}$. The coarsely closed set $a^{-1}(E_g)$
contains $\{y:e(ay)=by\}$ and is therefore in $u$. So it contains the limit $p$ of $u$, and it has nonempty
coarse interior by Step 1. Hence $E_g$ has the same property and contains $ap=x$.

*If $x\in E_g$, then $e(x)=gx$.* Otherwise let $U$ and $V$ be disjoint coarsely open sets with
$e(x)\in U$ and $gx\in V$. The set $e^{-1}(U)$ is open, so there are a coarsely open $W$ and a large $L$ with
$x\in W\cap L\subseteq e^{-1}(U)$. The coarsely open set $W\cap g^{-1}(V)$ contains $x$, and hence a point
$t$ with $e(t)=gt\in V$. Now $t\in W\subseteq\overline{W\cap L}$, and $e^{-1}(V)$ is an open
set containing $t$. So there is $z\in W\cap L$ with $e(z)\in V$. But $e(z)\in U$, a
contradiction.

*Conclusion.* Let $E_g$ and $E_h$ both have nonempty coarse interior, and suppose that
$g\ne h$. The coarse closures of the two interiors have a common point $x$ with
$g^{-1}hx\ne x$. It is in $E_g\cap E_h$, so $gx=e(x)=hx$, a contradiction.
So the same $g$ serves for all $x$, and $e$ is the motion $g$. Conversely every motion is a homeomorphism, since
it and its inverse are continuous. $\blacksquare$
