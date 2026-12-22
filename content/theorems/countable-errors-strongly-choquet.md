---
name: A strong Choquet strategy over a complete metric space up to countable sets
kind: general
concerns:
  properties: [strongly-choquet]
status: lean
lean: TopologyByExample.StronglyChoquetSpace.of_countable_errors
---
## Statement

Let $K$ be a nonempty complete metric space, $X$ a space and $s\colon K\to X$ an injective map. Suppose that the
following hold.

1. For every $y\in K$ and every neighbourhood $W$ of $s(y)$ there are a neighbourhood $V$ of $y$ and a countable
   $C\subseteq K$ with $s(V\setminus C)\subseteq W$.
2. For every $y\in K$ and every neighbourhood $V$ of $y$ there is a neighbourhood $W$ of $s(y)$ with
   $s^{-1}(W)\subseteq V$.
3. There are a function $\rho\colon X\to\mathbb N$ and for each $x\in X$ a neighbourhood $T(x)$ of $x$ such that every
   $z\in T(x)$ with $z\ne x$ satisfies $\rho(z)<\rho(x)$, or $x,z\in s(K)$ and $\rho(z)\le\rho(x)$.

Then $X$ is [strongly Choquet](../properties/strongly-choquet.md).

## Proof

Let $U_n$ be the neighbourhood of the marked point $x_n$ played by the first player in round $n$. If $x_n=s(y)$, then
condition 1 gives an $\varepsilon_n>0$ and a sequence $(c_{n,j})_j$ in $K$ such that $s(z)\in U_n$ for every $z$ in the
closed ball $\overline B(y,\varepsilon_n)$ that is not a term of the sequence.

*The strategy.* If $x_n\notin s(K)$, the second player answers with $U_n\cap T(x_n)$. Let $x_n=s(y_n)$. She chooses
$\delta_n>0$ with $\delta_n\le\varepsilon_n$ and $\delta_n\le2^{-n}$ such that $\overline B(y_n,\delta_n)$ contains none
of the points $c_{i,j}\ne y_n$ with $i<n$, $j\le n$ and $x_i\in s(K)$. By condition 2 the point $x_n$ has a neighbourhood
$W_n\subseteq U_n\cap T(x_n)$ with $s^{-1}(W_n)\subseteq\overline B(y_n,\delta_n)$, and she answers with such a $W_n$.

*The strategy wins.* Every $x_m$ with $m>n$ belongs to the answer in round $n$ and hence to $T(x_n)$. So
$\rho(x_0)\ge\rho(x_1)\ge\cdots$, and $\rho(x_n)$ is constant for $n\ge N$, for some $N$. If $x_N\notin s(K)$, then
condition 3 gives $x_n=x_N$ for all $n\ge N$, and $x_N\in\bigcap_nU_n$.

Let $x_N\in s(K)$. Then condition 3 gives $x_n=s(y_n)$ for all $n\ge N$. For $m>n\ge N$ we have
$y_m\in\overline B(y_n,\delta_n)$. So $(y_n)_{n\ge N}$ is a Cauchy sequence. Its limit $c$ belongs to
$\overline B(y_n,\delta_n)$ for all $n\ge N$. We show that $s(c)\in U_i$ for all $i\ge N$. As the sets $U_i$ decrease,
this gives $s(c)\in\bigcap_nU_n$.

If $c$ is not a term of the sequence $(c_{i,j})_j$, then $s(c)\in U_i$, because
$c\in\overline B(y_i,\varepsilon_i)$. Otherwise let $c=c_{i,j}$, and let $n>i$ and $n\ge j$. The ball
$\overline B(y_n,\delta_n)$ contains $c_{i,j}$, so $c=y_n$ by the choice of $\delta_n$. Hence
$s(c)=x_n\in U_n\subseteq U_i$. $\blacksquare$
