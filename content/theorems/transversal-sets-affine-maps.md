---
name: Continuous self-maps of sets meeting all transversal Cantor sets are affine
kind: general
status: lean
lean: TopologyByExample.SharpGraphs.exists_affine
concerns:
  properties: [contains-cantor-set, completely-metrizable]
references:
- {source: van-mill-1983-translations, locator: "§§2–3", note: "for the pattern of the argument, with subgroups of a separable group"}
---
## Statement

Let $F$ be a countable field and $K$ a countable set. For $k\in K$ let $V_k$ be a vector space over $F$ with
a completely metrizable topology in which addition, negation and multiplication by each scalar are continuous. Let $E$ be a
topological space with continuous maps $\pi_k\colon E\to V_k$, and let $X\subseteq E$. Write $C=\{0,1\}^{\mathbb N}$.

A *tripod family* for points $x_0,x_1,x_2\in E$ is a continuous map
$P\colon\{0,1,2\}\times[0,1]\times[0,\infty)\to E$ such that $P(i,s,\tau)\to x_i$ as $\tau\to\infty$ for all $i$ and $s$, the
point $P(i,s,0)$ does not depend on $i$, and for every $k$ the fibres of $\pi_k\circ P$ are countable.

Suppose that the following hold.

1. If $\varphi\colon C\to E$ is continuous and all $\pi_k\circ\varphi$ are injective, then $\varphi(z)\in X$ for some $z$.
2. Let $\varphi$ be as in 1, let $k\in K$ and let $y\colon C\to V_k$ be continuous such that
   $y-t\,(\pi_k\circ\varphi)$ is injective for every $t\in F$. Then there is a $z$ with $\varphi(z)\in X$ and $y(z)\notin\pi_k(X)$.
3. Any three points of $E$ have a tripod family.

Let $f\colon X\to X$ be continuous, and let $k\in K$ be such that $\pi_k$ is not constant on $X$.
Then there are $t\in F$ and $c\in V_k$ with $\pi_k(f(x))=t\,\pi_k(x)+c$ for all $x\in X$.

## Proof

We first find such $t$ and $c$ for any three given points $x_0,x_1,x_2\in X$. Let $P$ be a tripod family for them
and write $T=\{0,1,2\}\times[0,1]\times[0,\infty)$, a [Polish space](../properties/polish.md).

*Covering by fibres.* Let $g(\rho)=(\rho,\pi_k(f(P(\rho))))$ for $\rho\in P^{-1}(X)$, and let $G$ be the closure of the image of $g$ in
$T\times V_k$. The domain of $g$ is separable, so $G$ is separable, and as a closed
subset of a completely metrizable space it is Polish. If $(\rho,y)\in G$ and $P(\rho)\in X$, then
$y=\pi_k(f(P(\rho)))$ by continuity. Consider on $G$ the countably many maps
$$
(\rho,y)\mapsto\pi_j(P(\rho))\ (j\in K),\qquad (\rho,y)\mapsto y-t\,\pi_k(P(\rho))\ (t\in F).
$$
Suppose that there is a continuous map $z\mapsto(\rho(z),y(z))$ from $C$ to $G$ whose compositions with all these maps are
injective. By 2, applied to $\varphi=P\circ\rho$ and $y$, there is a $z$ with $P(\rho(z))\in X$ and
$y(z)\notin\pi_k(X)$. But $y(z)=\pi_k(f(P(\rho(z))))$, a contradiction. By the theorem on
[countably many maps on a Polish space](countable-fibres-or-cantor-set.md) there are countable sets $S_j\subseteq V_j$ for $j\in K$
and $S'_t\subseteq V_k$ for $t\in F$ such that every $(\rho,y)\in G$ has $\pi_j(P(\rho))\in S_j$ for some $j$ or
$y-t\,\pi_k(P(\rho))\in S'_t$ for some $t$.

*Small sets of parameters.* Let $Z\subseteq T$ be a $G_\delta$ set such that $Z\cap P^{-1}(X)$ is countable. We show that $Z$ is countable. The
set $Z'=Z\setminus P^{-1}(X)$ arises from $Z$ by removing countably many points, so it is a $G_\delta$ set as well, and hence Polish. By 1 there is no
continuous map from $C$ to $Z'$ whose compositions with all $\pi_j\circ P$ are injective. So $Z'$ is covered by
countably many fibres of these maps, by the same theorem. These fibres are countable.

*A decomposition.* For $t\in F$ and $c\in S'_t$ let
$$
A_{t,c}=\{x\in X:\pi_k(f(x))=t\,\pi_k(x)+c\}
$$
and let $\overline{A_{t,c}}$ be its closure in $E$. Since $A_{t,c}$ is closed in $X$, we have $\overline{A_{t,c}}\cap X=A_{t,c}$.
The sets $P^{-1}(\overline{A_{t,c}})$ are countably many closed subsets of $T$.

Let $Z_1$ be the set of parameters outside all of them, a $G_\delta$ set. For $\rho\in Z_1\cap P^{-1}(X)$ the
point $P(\rho)$ belongs to no $A_{t,c}$, so $\pi_j(P(\rho))\in S_j$ for some $j\in K$. There are only countably many such
parameters, since the fibres of $\pi_j\circ P$ are countable. Hence $Z_1$ is countable.

For distinct pairs $(t,c)$ and $(t',c')$ let $Z_2=P^{-1}(\overline{A_{t,c}}\cap\overline{A_{t',c'}})$. For $\rho\in Z_2\cap P^{-1}(X)$
the vector $v=\pi_k(P(\rho))$ satisfies $tv+c=t'v+c'$. This is impossible if $t=t'$. Otherwise it
determines $v$, so $\rho$ belongs to one fibre of $\pi_k\circ P$. Hence $Z_2$ is countable.

So there is an $s\in[0,1]$ such that no $(i,s,\tau)$ belongs to $Z_1$ or to one of the sets $Z_2$. For
this $s$ and each $i$ the ray $[0,\infty)$ is the disjoint union of the closed sets
$\{\tau:P(i,s,\tau)\in\overline{A_{t,c}}\}$. By
[Sierpiński's theorem](sierpinski-theorem.md) every interval $[0,\tau]$ meets only one of them, and so the whole ray is contained
in one of them. The points $P(i,s,0)$ agree for $i=0,1,2$, so the same pair $(t,c)$ belongs to
all three rays. Letting $\tau\to\infty$ we get $x_i\in\overline{A_{t,c}}\cap X=A_{t,c}$ for $i=0,1,2$.

*All points.* Choose $a,b\in X$ with $\pi_k(a)\ne\pi_k(b)$ and let $(t,c)$ be a pair for the points $a,b,b$. For
$x\in X$ let $(t',c')$ be a pair for $a,b,x$. Subtracting the equations for $a$ and $b$ gives
$$
t\,(\pi_k(a)-\pi_k(b))=\pi_k(f(a))-\pi_k(f(b))=t'\,(\pi_k(a)-\pi_k(b)).
$$
So $t=t'$, and then $c=c'$ by the equation for $a$. Hence $\pi_k(f(x))=t\,\pi_k(x)+c$. $\blacksquare$
