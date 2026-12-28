---
name: Monotone normality at a retract with isolated complement
kind: general
concerns: {properties: [monotonically-normal, t1]}
status: lean
lean: TopologyByExample.MonotonicallyNormalSpace.of_isolated_retract
---
## Statement

Let $Y$ be [T₁](../properties/t1.md), $X$ a
[monotonically normal](../properties/monotonically-normal.md)
subspace and $p:Y\to X$ a continuous retraction.
If every point of $Y\setminus X$ is isolated in $Y$, then $Y$
is monotonically normal.

## Proof

Let $m$ be a monotone normality operator on $X$. For an open
neighbourhood $U$ of $y$ in $Y$, set
$$
M(y,U)=
\begin{cases}
U\cap p^{-1}(m(y,U\cap X)), &y\in X,\\
\{y\}, &y\notin X.
\end{cases}
$$
This is an open neighbourhood of $y$ contained in $U$.

Suppose $M(y,U)$ meets $M(z,V)$. If $y$ or $z$ is outside $X$,
the intersection contains that point and gives $y\in V$ or
$z\in U$ respectively. Otherwise projecting a point of the
intersection shows that $m(y,U\cap X)$ meets $m(z,V\cap X)$.
Again $y\in V$ or $z\in U$, as required. $\blacksquare$
