---
name: 'All five $\alpha$-properties agree on dense subsets of countable powers of leading-index groups'
kind: general
concerns:
  properties: [countable, t1, alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.Leading.dense_power_alpha_iff
---
## Statement

Let $G$ be a [leading-index group](../families/leading-index-groups/index.md)
with [$T_1$](../properties/t1.md) label space $X$ and root $r$.
For any countable $I$, any dense $D\subseteq G^I$ and
$k\in\{1,1.5,2,3,4\}$, the subspace $D$ has $\alpha_k$ if and
only if $G^I$ has $\alpha_k$.
The properties in question are
[$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md)
and [$\alpha_4$](../properties/alpha-4.md).

## Proof

One direction follows from [heredity](alpha-properties-hereditary.md).
The empty product is a singleton. If $G$ contains no convergent
sequence of distinct points, then $G$
[has $\alpha_1$](not-has-nontrivial-convergent-sequence-implies-alpha-1.md).
Hence so does [every countable power](alpha-1-product-bound.md),
which gives all five properties.

Otherwise let $v_n\to x$ in $G$ with the $v_n$ distinct. Eventually
$v_n$ is different from $x$ and lies in the basic neighbourhood
$N(x,X)$. The resulting upward steps have nonroot labels, and these
labels converge to $r$ by the definition of $N(x,U)$.

Thus we can [reproduce the neighbourhoods of each countable set](leading-index-dense-power-traces.md)
at any prescribed point using an injection into $D$. The
[transfer theorem](countable-traces-alpha.md) gives the converse,
including for $\alpha_{1.5}$ since the injections preserve disjointness.
$\blacksquare$
