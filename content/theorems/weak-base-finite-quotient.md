---
name: Finite-to-one quotients of weakly first countable spaces
kind: general
concerns:
  properties: [weakly-first-countable]
status: lean
lean: TopologyByExample.RadialMore.Weak.quotient_finite
---
## Statement

Let $q:X\to Y$ be a quotient map with finite fibres. If $X$ is
[weakly first countable](../properties/weakly-first-countable.md),
so is $Y$.

## Proof

Choose a decreasing weak base $B_n(x)$ at each $x\in X$ and put
$$
C_n(y)=\bigcup_{q(x)=y}q[B_n(x)].
$$
These sets contain $y$ and decrease with $n$.

*Open sets pass the test.* If $U$ is open and $y\in U$, for each
$x$ over $y$ choose $n_x$ with $B_{n_x}(x)\subseteq q^{-1}(U)$.
The fibre is finite and nonempty. For $n=\max_{q(x)=y}n_x$ we have
$C_n(y)\subseteq U$.

*The test gives openness.* Suppose each $y\in U$ has some
$C_n(y)\subseteq U$. Then $B_n(x)\subseteq q^{-1}(U)$ for each
$x$ over this $y$. The weak base test makes $q^{-1}(U)$ open, so
$U$ is open by the quotient topology. $\blacksquare$
