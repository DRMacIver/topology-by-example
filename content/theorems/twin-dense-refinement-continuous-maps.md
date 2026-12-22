---
name: Declaring two disjoint dense sets open preserves maps to regular spaces
kind: general
status: lean
lean: TopologyByExample.TwinDense.continuous_iff
---
## Statement

Let $D_0$ and $D_1$ be disjoint dense subsets of a space $X$ such that
$R=X\setminus(D_0\cup D_1)$ is also dense. Let $X^*$ be the set $X$ with
the coarsest topology that contains the topology of $X$ and in which $D_0$
and $D_1$ are open. Then a map from $X^*$ to a [regular](../properties/regular.md) space
is continuous if and only if it is continuous on $X$.

## Proof

The topology of $X^*$ is finer than that of $X$, which gives one direction. A point
of $R$ has the same neighbourhoods in both spaces. A point of $D_i$ has the sets
$U\cap D_i$ as a neighbourhood base in $X^*$, where $U$ is an open neighbourhood
in $X$. Thus for each $y\in X$ there is $i$ such that every neighbourhood of $y$ in
$X^*$ contains $U\cap D_i$ for some neighbourhood $U$ of $y$ in $X$.

(1) Let $U$ be open in $X$, let $y\in U$ and suppose that $y\notin D_{1-i}$. Then $y$
lies in the closure of $U\cap D_i$ in $X^*$. Indeed a neighbourhood of $y$ in $X^*$
contains $V\cap D_i$ for some neighbourhood $V$ of $y$ in $X$, and
$V\cap U\cap D_i$ is nonempty by density.

Let $f\colon X^*\to Y$ be continuous with $Y$ regular. Fix $x\in X$ and a closed
neighbourhood $N$ of $f(x)$. Choose a closed neighbourhood $M$ of $f(x)$ contained in
the interior of $N$. By continuity in $X^*$ there are $i$ and an open neighbourhood $U$
of $x$ in $X$ such that $f(U\cap D_i)\subseteq M$. By (1) and continuity in $X^*$ we
have $f(U\cap R)\subseteq M$.

Let $y\in U$. We show that $f(y)\in N$. Let $K$ be a closed neighbourhood of $f(y)$.
There are $j$ and an open neighbourhood $V\subseteq U$ of $y$ in $X$ such that
$f(V\cap D_j)\subseteq K$. As before $f(V\cap R)\subseteq K$. Since $R$ is dense,
there is $z\in V\cap R$, and $f(z)\in K\cap M$. The closed neighbourhoods of $f(y)$
form a base, so $f(y)$ lies in the closure of $M$, which is contained in $N$.
Thus $f(U)\subseteq N$. $\blacksquare$

Since the real line is regular, $X$ and $X^*$ have the same continuous real functions. Hence $X^*$ is
[pseudocompact](../properties/pseudocompact.md) if and only if $X$ is, and every
continuous real function on $X^*$ is constant if and only if the same holds for $X$.
