---
name: 'Layered topologies and the original topology have the same continuous maps to regular spaces'
kind: general
concerns:
  properties: [regular]
status: lean
lean: TopologyByExample.Layered.continuous_base_iff
---
## Statement

Let $X$ be a [regular](../properties/regular.md) T₁ space without isolated points, let $P$ be a partially ordered set and let $\ell:X\to P$ be a function such that every infinite subset of $X$ has an accumulation point $x$ with $\ell(x)=p$, for each $p\in P$. Suppose that any two elements of $P$ are joined by a
finite chain of elements with neighbouring ones comparable. Let $X_\ell$ be the set $X$ with the topology in which the sets $\{y\in U:\ell(y)\ge\ell(x)\}$, for $U$ an open neighbourhood of $x$ in $X$, are the basic neighbourhoods of $x$.

Then a function from $X$ to a regular space is continuous on $X_\ell$ if and only if it is continuous on $X$.

## Proof

The topology of $X_\ell$ is finer than that of $X$, so continuity on $X$ implies continuity on $X_\ell$.

Write $X_p$ for the set of points with value $p$.

*Every nonempty open set $U$ of $X$ meets each $X_p$.* As $X$ is regular, $U$ contains the closure in $X$ of a nonempty open set $W$. Since $X$ is a T₁ space without isolated points, $W$ is infinite. So $W$ has an accumulation point in $X_p$, and this point lies in $\overline W\subseteq U$.

*For $p\le q$ and $U$ open in $X$, each point $x\in U\cap X_p$ is in the closure of $U\cap X_q$ in $X_\ell$.* Let $V$ be an open neighbourhood of $x$ in $X$. The nonempty open set $U\cap V$ contains a point $y$ with $\ell(y)=q\ge\ell(x)$. So $y$ belongs to $U\cap X_q$ and to the basic neighbourhood of $x$ given by $V$.

Let $Y$ be regular, let $f:X_\ell\to Y$ be continuous, let $x\in X$ and let $C$ be a closed neighbourhood of $f(x)$. Such sets $C$ form a base of neighbourhoods of $f(x)$. We find a neighbourhood of $x$ in $X$ which $f$ maps into $C$. As $f$ is continuous on $X_\ell$, there is an open neighbourhood $U$ of $x$ in $X$ such that $f(y)\in C$ for all $y\in U$ with $\ell(y)\ge\ell(x)$. Let $p\le q$ in $P$. We show that $f(U\cap X_p)\subseteq C$ if and only if $f(U\cap X_q)\subseteq C$.

*If $f(U\cap X_q)\subseteq C$.* The set $f^{-1}(C)$ is closed in $X_\ell$ and contains $U\cap X_q$, so it contains $U\cap X_p$.

*If $f(U\cap X_p)\subseteq C$.* Suppose that $f(y)\notin C$ for some $y\in U\cap X_q$. As $Y$ is regular, there is a closed neighbourhood $D$ of $f(y)$ disjoint from $C$. As $f$ is continuous on $X_\ell$ and $\ell(y)=q$, there is an open neighbourhood $V\subseteq U$ of $y$ in $X$ such that $f(V\cap X_q)\subseteq D$. By the first case, applied to $V$ and $D$, we have
$f(V\cap X_p)\subseteq D$. But $V\cap X_p$ is nonempty, and $f(V\cap X_p)\subseteq f(U\cap X_p)\subseteq C$, a contradiction.

Since any two elements of $P$ are joined by a chain of comparabilities and $f(U\cap X_{\ell(x)})\subseteq C$, it follows that $f(U\cap X_p)\subseteq C$ for every $p\in P$, that is, $f(U)\subseteq C$. So $f$ is continuous at $x$ in the topology of $X$. $\blacksquare$
