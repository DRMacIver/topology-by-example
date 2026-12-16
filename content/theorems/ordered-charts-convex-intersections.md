---
name: Path-connected sets meet ordered charts in convex sets when first homology vanishes
kind: general
concerns:
  properties: [linearly-orderable, trivial-first-homology, path-connected, t1]
status: lean
lean: TopologyByExample.OrderedContraction.chart_convex
---
## Statement

Let $X$ be a [$T_1$](../properties/t1.md) space with
[trivial first integral homology](../properties/trivial-first-homology.md).
Let $V\subseteq X$ be open and [path connected](../properties/path-connected.md),
with its topology induced by a linear order. For every path-connected
subset $U$ of $X$, the intersection $U\cap V$ is order convex in $V$.

## Proof

Suppose $a<p<b$ in $V$ with $a,b\in U$ and $p\notin U$.
Put $W=X\setminus\{p\}$. Since $H_1(X;\mathbb Z)=0$, the
Mayer–Vietoris sequence for the open cover $W,V$ gives an injection
$$
H_0(W\cap V;\mathbb Z)\longrightarrow H_0(W;\mathbb Z)\oplus H_0(V;\mathbb Z).
$$
The difference $[a]-[b]$ maps to zero, since $a,b$ are joined by
a path in $U\subseteq W$ and also by a path in $V$. But the open
rays below and above $p$ separate $a$ from $b$ in $W\cap V$, so they
represent different generators in degree zero. This contradicts
injectivity. $\blacksquare$
