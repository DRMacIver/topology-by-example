---
name: A positive extension with a uniform local bound
kind: general
concerns: {properties: [metrizable]}
status: lean
lean: TopologyByExample.exists_controlled_extension_pos
---
## Statement

Let $S$ be closed in a metric space $(Z,d)$ and let
$v:S\to[0,\infty)$ be continuous. There is a continuous extension
$u:Z\to[0,\infty)$, positive on $Z\setminus S$, such that for
$x\in S$, $y\in Z$ and $r\in\mathbb R$,
$$
 \bigl(\forall a\in S,\ d(a,x)\leq4d(y,x)\ \Longrightarrow\
 v(a)<r\bigr)
 \quad\Longrightarrow\quad u(y)<r+d(y,x).
$$

## Proof

If $S$ is empty, take $u=1$. Otherwise take an
[extension with local convex bounds](controlled-metric-extension.md)
$w:Z\to\mathbb R$. The convex set $[0,\infty)$ contains all
prescribed values, so $w$ is nonnegative. Under the displayed
hypothesis the convex set $(-\infty,r)$ contains the relevant
prescribed values, so $w(y)<r$. Now take $u(y)=w(y)+d(y,S)$.
The added term is continuous, vanishes precisely on $S$ and is
at most $d(y,x)$ for every $x\in S$. $\blacksquare$
