---
value: false
status: lean
lean: TopologyByExample.FiniteSubsetOrder.CodedLimits.not_fg
---
Let $C$ be the four-point space $\{a_0,a_1,b_0,b_1\}$ whose open sets are the upper sets for the
order $a_i<b_j$ $(i,j\in\{0,1\})$. This is the [pseudocircle](../pseudocircle/index.md), and its
[fundamental group is infinite cyclic](../pseudocircle/results/fundamental-group.md). Fix $i\in I$, and let $c=\{i^-,i^+\}\in D_{03}$.

*Retractions onto $C$.* For $y\in G$ define $r_y:X\to C$ as follows. The point $(y,3)$ goes to
$b_0$, the point $(y+c,0)$ to $a_0$, every other point of the ordered set below $(y,3)$ to $a_1$,
and all remaining points to $b_1$. We show that $r_y$ is continuous.

First, it preserves the order. The only case to check is that no $q$ satisfies
$(y+c,0)<q<(y,3)$. For such a $q=(w,b)$ the sum of $y+c+w\in D_{0b}$ and $w+y\in D_{b3}$ would be
$c$. One of the two is $\varnothing$, so the other is $c$. But $c$ belongs to no $D_{ab}$ except
$D_{03}$, and $0<b<3$.

Now let $U\subseteq C$ be a nonempty open set. It contains $b_0$ or $b_1$, and $r_y^{-1}(U)$
satisfies condition 1. If the preimage contains a point $(g,2)$, whose image is $a_1$ or $b_1$, then
$b_1\in U$, and the preimage contains all points $\hat x$. This gives condition 3. For condition 2
let $(x,0)\in r_y^{-1}(U)$, and let $N$ consist of $i$ and all $n$ with $n^+\in x+y$. Let $z$
agree with $x$ as in condition 2. Then $x+y\subseteq z+y$, and the sets $x+y$ and $z+y$ agree on
$i^-$ and $i^+$. The only member of $D_{03}$ containing both $i^-$ and $i^+$ is $c$.

* If $(x,0)\not\le(y,3)$, then $z+y\notin D_{03}$, and both points go to $b_1$.
* If $x=y+c$, then $z+y$ contains $i^-$ and $i^+$. So $z+y=c$ or $z+y\notin D_{03}$, and the image
  of $(z,0)$ is $a_0$ or $b_1$.
* If $(x,0)\le(y,3)$ and $x\ne y+c$, then $x+y$ does not contain both $i^-$ and $i^+$, so
  $z\ne y+c$. The image of $(z,0)$ is $a_1$ or $b_1$.

In each case the image of $(z,0)$ is at least that of $(x,0)$, so it is in $U$.

The map $k_y:C\to X$ given by
$$
a_0\mapsto(y+c,0),\quad a_1\mapsto(y,0),\quad b_0\mapsto(y,3),\quad b_1\mapsto(y+\{i^-\},3)
$$
preserves the order, so it is continuous, and $r_y\circ k_y$ is the identity of $C$.

*Paths missing $(y,3)$.* Let $\gamma$ be a loop in $X$ that misses $(y,3)$. Then $r_y\circ\gamma$
is a loop in $C\setminus\{b_0\}$. This space is contractible: the homotopy that is the identity at time
$0$ and constantly $b_1$ at positive times is continuous, since every nonempty open subset
contains $b_1$. So $r_y\circ\gamma$ is null-homotopic.

*A sequence of top points.* Let $i_0,i_1,\dots$ be distinct elements of $I$, and put
$y_n=\{i_k^-:k<3n\}$. A [column](index.md) $K_x$ contains $(y_n,3)$ for at most one $n$. Indeed, suppose it
does for $n<m$. Then there are $u$ and $v$ with the same left elements as $x$ and
$u+y_n,v+y_m\in D_{03}$. Each of the three elements $i_k^-$ with $3n\le k<3n+3$ belongs to
exactly one of $u+y_n$ and $v+y_m$. So one of these sets contains two left elements, which is
impossible. Every point of $X$ thus has a neighbourhood containing at most one $(y_n,3)$: a
column for a point of the ordered set, and $\{\hat x\}$ for $\hat x$. By compactness a path meets
only finitely many of the points $(y_n,3)$.

*Conclusion.* Suppose that finitely many loops generate the fundamental group at
$p=(\varnothing,0)$. For some $n$ none of them meets $(y_n,3)$, and $r=r_{y_n}$ induces the trivial
homomorphism on the fundamental group at $p$. If $q\le q'$ in the ordered set, the map equal to $q$
at time $0$ and to $q'$ at positive times is a path, since every open set containing $q$ contains
$q'$. The points $(x,0)$ and $(x+\{i_k^-\},0)$ both lie below $(x+\{i_k^-\},2)$. So adding the elements of $y_n$ one at a time gives a path $\gamma$ from $p$ to $(y_n,0)=k_{y_n}(a_1)$. Let $\omega$ be a loop in $C$ at $a_1$. The image under $r$ of the loop
that follows $\gamma$, then $k_{y_n}\circ\omega$, then $\gamma$ backwards is null-homotopic. This image is a
conjugate of $\omega$ by the path $r\circ\gamma$. So $\omega$ is null-homotopic, and $C$ has trivial
fundamental group, a contradiction. $\blacksquare$
