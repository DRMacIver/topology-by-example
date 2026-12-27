---
name: 'Metrization by a strong development'
kind: general
concerns:
  properties: [t1, developable, collectionwise-normal, metrizable]
status: lean
lean: TopologyByExample.MooreGraphs.Strong.metrizable
---
## Statement

Suppose a $T_1$ space has decreasing open neighbourhoods
$G_n(x)$ at each $x$ with the following property. For each
neighbourhood $U$ of $x$ there is an $n$ such that
$$
G_n(y)\cap G_n(x)\ne\varnothing\ \Longrightarrow\ G_n(y)\subseteq U
\qquad\text{for all }y.
$$
Then the space is metrizable.

## Proof

The covers $\{G_n(y):y\in X\}$ form a development because
a member containing $x$ meets $G_n(x)$.

Let $(F_i)$ be a discrete family of closed sets. For each
$p\in F_i$ choose $n(p)$ so that all $G_{n(p)}(y)$ meeting
$G_{n(p)}(p)$ miss all the other $F_j$. This is possible
since any subfamily has closed union by local finiteness.
Take $U_i=\bigcup_{p\in F_i}G_{n(p)}(p)$.

If $G_{n(p)}(p)$ meets $G_{n(q)}(q)$ for $p,q$ from different
members, suppose $n(p)\le n(q)$. Then $G_{n(p)}(q)$ meets
$G_{n(p)}(p)$ and contains $q$, contrary to the choice at $p$.
Thus the $U_i$ are disjoint, giving collectionwise normality.
Apply the [metrization theorem](collectionwise-normal-t1-developable-implies-metrizable.md). $\blacksquare$
