---
name: Point-finite neighbourhood assignments give weak σ-discreteness in T₁ spaces
kind: general
concerns: {properties: [weakly-sigma-discrete, t1]}
status: lean
lean: TopologyByExample.WeaklySigmaDiscreteSpace.of_pointFinite_assignment
---
## Statement

Suppose each $x$ in a [T₁](../properties/t1.md) space $X$ has an open
neighbourhood $U_x$ so that each point belongs to $U_x$ for only finitely
many indices $x$. Then $X$ is
[weakly σ-discrete](../properties/weakly-sigma-discrete.md).

## Proof

Write $S(y)=\{x:y\in U_x\}$ and $D_n=\{y:|S(y)|=n\}$. The finite
intersection $\bigcap_{x\in S(y)}U_x$ is an open neighbourhood of $y$
on which $S(z)\supseteq S(y)$. Thus each initial union
$\bigcup_{i<n}D_i$ is closed. If $z$ lies in this neighbourhood and in
the same layer as $y$, then $S(z)=S(y)$, so $z\in S(y)$. Remove the
finitely many points of $S(y)$ other than $y$ to isolate it in its layer.
$\blacksquare$
