---
name: Convergent diagonals in sequential pointwise function spaces
kind: general
concerns:
  properties: [sequential, t2]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.exists_convergent_diagonal
---
## Statement

Suppose $X$ admits a decreasing sequence $(U_n)$ of clopen sets whose
intersection is not open. Let $Y$ be [Hausdorff](../properties/t2.md)
with at least two points, and suppose the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is [sequential](../properties/sequential.md).

Consider an array $u_{n,m}\in C_p(X,Y)$ with $u_{n,m}\to g_n$ as
$m\to\infty$ for each $n$, and $g_n\to f$ as $n\to\infty$.
There are indices $a_k,b_k$ with $a_k\to\infty$ such that
$u_{a_k,b_k}$ converges in $C_p(X,Y)$.

## Proof

Write $I=\bigcap_n U_n$ and choose $p\in I$ outside the interior of $I$.
For each $n$, the set $E_n=U_n\setminus I$ has $p$ in its closure,
since every neighbourhood of $p$ meets $U_n$ in a neighbourhood of $p$.
Each point of $X$ belongs to only finitely many $E_n$.

For each $n$ take $c_n\ne g_n(p)$ in $Y$. Change $u_{n,m}$ on the
clopen set $U_n\setminus U_m$ to the constant $c_n$, leaving it
unchanged elsewhere. Call the resulting continuous function $v_{n,m}$.
As $m\to\infty$ the modified row converges in $Y^X$ to
$$
z_n(x)=
\begin{cases}
 c_n & x\in E_n,\\
 g_n(x) & x\notin E_n.
\end{cases}
$$
This limit is discontinuous at $p$, since it takes the constant value
$c_n$ on $E_n$ and a different value at $p$.

In each row discard an initial segment so that no remaining term equals
$f$. This is possible since $z_n\ne f$ and $Y^X$ is Hausdorff. Each
remaining row is closed in $C_p(X,Y)$. Indeed adjoining its limit makes
it compact and hence closed in $Y^X$, and the limit lies outside
$C_p(X,Y)$.

Let $B$ be the union of the remaining rows. Its closure in $Y^X$
contains every $z_n$, and $z_n\to f$ pointwise because each point
eventually lies outside $E_n$. Thus $f\in\overline B\setminus B$ in
$C_p(X,Y)$. By sequentiality some sequence $v_{a_k,b_k}$ in $B$
converges to a member of $C_p(X,Y)$ outside $B$. Each finite union
of rows is closed, so $a_k\to\infty$. At any fixed point the original
and modified functions eventually agree, as the change in row $n$ is
confined to $E_n$. Hence $u_{a_k,b_k}$ converges to the same limit.
$\blacksquare$
