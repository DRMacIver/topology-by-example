---
name: Tripod families in products with fifth powers
kind: general
status: lean
lean: TopologyByExample.SharpGraphs.nonempty_tripod
concerns:
  properties: [path-connected]
---
## Statement

For every $k$ in a set $K$ let $W_k$ be a [path connected](../properties/path-connected.md) abelian topological
group, let $g_k\colon\mathbb R\to W_k$ be continuous, injective on $[0,1]$ and with $g_k(0)=0$, and let $M_k$ be a path connected space. Let $U$ be a path connected
space and
$$
E=\prod_{k\in K}(W_k^5\times M_k)\times U .
$$
For $k\in K$ let $\pi_k$ be a map on $E$ such that $\pi_k(e)$ determines the component of $e$ in $W_k^5$.
Then any three points of $E$ have a [tripod family](transversal-sets-affine-maps.md) with respect to the maps $\pi_k$.

## Proof

Let $x_0,x_1,x_2\in E$. We describe $P(i,s,\tau)$ by means of $v=3/(1+\tau)$, which
decreases from $3$ to $0$ as $\tau$ runs from $0$ to infinity. Put
$$
c_n=\min(\max(v-n,0),1)\qquad(n=0,1,2).
$$
So $c_0$ grows from $0$ to $1$ while $v\in[0,1]$, then $c_1$ grows while $v\in[1,2]$, and finally $c_2$ grows while $v\in[2,3]$.

*The factors $M_k$ and $U$.* Choose paths from the component of $x_i$ to that of $x_0$ and follow them at the
parameter $\min(v,1)$. This is continuous, tends to the component of $x_i$ as $v\to0$, and does not depend on $i$ for $v=3$.

*The factors $W_k^5$.* Fix $k$, write $g=g_k$, and let $\gamma_{i,n}\colon[0,1]\to W_k$ be a path from the $n$-th entry of the component of $x_i$
to $0$, for $n=0,\dots,4$. Let the component of $P(i,s,\tau)$ have the entries
$$
\begin{aligned}
&\gamma_{i,0}(c_2)+g\big(c_0(1-c_2)\big),\\
&\gamma_{i,1}(c_2)+g\big(s\,c_0(1-c_2)\big),\\
&\gamma_{i,2}(c_1)+g\big(s\,c_1\big),\\
&\gamma_{i,3}(c_2)+g\big(c_1(1-c_2)\big),\\
&\gamma_{i,4}(c_1)+g\big(c_2\big).
\end{aligned}
$$
These are continuous functions of $s$ and $v$. For $v=0$ all $c_n$ vanish, and we get the component of $x_i$. For
$v=3$ all $c_n$ are $1$, and we get $(0,0,g(s),0,g(1))$, which does not depend on $i$.

*Countable fibres.* We show that for fixed $i$ the five entries determine $s$ and $v$ when $v$ is restricted to
one of the intervals $(0,1]$, $[1,2]$ and $[2,3]$.

- For $v\in(0,1]$ we have $c_1=c_2=0$ and $c_0=v$. The first entry determines $g(v)$, and so $v$. The second determines $g(sv)$, and so $sv$ and $s$.
- For $v\in[1,2]$ we have $c_0=1$, $c_2=0$ and $c_1=v-1$. The fourth entry determines $v$ and the second determines $s$.
- For $v\in[2,3]$ we have $c_0=c_1=1$ and $c_2=v-2$. The fifth entry determines $v$ and the third determines $s$.

Since $v>0$ always, a point of $W_k^5$ comes from at most nine parameters $(i,s,\tau)$. As $\pi_k$ determines the component in $W_k^5$, its composition
with $P$ has finite fibres. $\blacksquare$
