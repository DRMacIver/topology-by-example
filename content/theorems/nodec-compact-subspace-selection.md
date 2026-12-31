---
name: 'Strict Fréchet selection and $\alpha_1$ on compact subspaces of nodec spaces'
kind: general
concerns:
  properties: [nodec, r1, k1-hausdorff, compact, alpha-1, strictly-frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.compact_nodec_selection
---
## Statement

Suppose $X$ is [nodec](../properties/nodec.md) and either
[$R_1$](../properties/r1.md) or [$k_1$-Hausdorff](../properties/k1-hausdorff.md).
Each [compact](../properties/compact.md) subspace has
[$\alpha_1$](../properties/alpha-1.md) and is
[strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).

## Proof

Let $K$ be a compact subspace. It is $R_1$ under either hypothesis,
since in the second case $K$ is Hausdorff. It is nodec since a
nowhere dense set in $K$ remains nowhere dense in $X$. Consequently
$K$ is [hereditarily paracompact](nodec-compact-imply-hereditarily-paracompact.md)
and therefore [Fréchet–Urysohn](compact-hereditarily-paracompact-r1-implies-frechet-urysohn.md).
In particular it has countable tightness, since a converging sequence
has countable range.

The space $K$ has pointwise countable type, with $K$ itself as the
compact witness. The hereditary paracompactness theorems now give
[$\alpha_1$](pointwise-countable-type-paracompact-alpha-1.md)
and [strict Fréchet selection](pointwise-countable-type-paracompact-strictly-frechet-urysohn.md).
$\blacksquare$
