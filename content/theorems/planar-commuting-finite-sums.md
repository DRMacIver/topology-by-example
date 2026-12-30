---
name: 'Common fixed points from estimates along finite sums'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.common_fixed_sums
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement. Let
$(f_i)_{i\in I}$ be commuting continuous self-maps of $K$.
For each $i$ choose a sequence of positive integers with
[finite sums](idempotent-finite-sums.md) $S_i$. Suppose for all
$i,x,y$ that
$$
\limsup_{\substack{n\to\infty\\ n\in S_i}}
|f_i^{n+1}(x)-f_i^{n+1}(y)|\le |x-y|.
$$
Then the maps have a common fixed point.

## Proof

[Replace the family](commuting-iterate-limits.md) by commuting
nonexpansive maps on $K$ with the same fixed point sets. These
have a [common fixed point](planar-commuting-nonexpansive.md),
which therefore works for the original family. $\blacksquare$

For example, the sequence $1,3,9,\ldots$ permits testing just
those iterates one step beyond positive integers having only
$0$ and $1$ as ternary digits. These indices have density zero,
since below $3^m$ there are only $2^m$ possible digit strings.
