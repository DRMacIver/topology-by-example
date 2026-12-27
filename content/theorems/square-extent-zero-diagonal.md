---
name: 'A zero-set diagonal and countable extent of the square'
kind: general
concerns:
  properties: [t1, countable-extent, submetrizable, separable-compression]
status: lean
lean: TopologyByExample.SquareExtent.compression
references:
  - source: hart-van-mill-simon-2014-recent-progress-iii
    locator: 'Gruenhage, Generalized metrizable spaces, Theorem 2.2, author copy p. 4'
    note: 'Gruenhage attributes the theorem to Buzyakova. The argument with maximal families below is independent.'
---
## Statement

Let $X$ be a $T_1$ space whose square has
[countable extent](../properties/countable-extent.md).
Suppose the diagonal is a zero set in $X^2$, so that a continuous
function $f:X^2\to\mathbb R$ vanishes exactly on the diagonal.
Then $X$ has a [separable metrizable compression](../properties/separable-compression.md).

## Proof

For $n\in\mathbb N$ let $K_n=\{p:|f(p)|\ge 1/(n+1)\}$. On each
closed set $K_n$ consider the symmetric relation
$$
p\mathrel R q
\quad\Longleftrightarrow\quad
f(p_1,q_1)=f(p_1,q_2)\ \text{ or }\ f(q_1,p_1)=f(q_1,p_2).
$$
The relation is closed and no point is related to itself.
By the maximal principle take $E_n\subseteq K_n$ maximal subject
to every two distinct members being related. Unions of chains
preserve the requirement.

Every point of $K_n$ has a neighbourhood whose square misses the
relation. This neighbourhood meets $E_n$ in at most one point, so
by the $T_1$ axiom no point of $K_n$ is an accumulation point
of $E_n$. Since $K_n$ is closed, countable extent makes $E_n$
countable.

For any $(x,y)\in K_n$ there is $p\in E_n$ with
$f(p_1,x)\ne f(p_1,y)$. Otherwise $(x,y)$ is related to every
member of $E_n$ and can be added to it. Thus the first coordinates
of $\bigcup_n E_n$ form a countable set $A$ for which
$$
x\longmapsto(f(a,x))_{a\in A}
$$
is a continuous injection into $\mathbb R^A$. Pull back the topology
of the image. $\blacksquare$
