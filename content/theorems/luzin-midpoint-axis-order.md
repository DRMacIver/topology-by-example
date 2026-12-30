---
name: 'Embedding and quotient orders of products of selected axes'
kind: general
concerns:
  properties: [connected, punctiform, rigid, fixed-point-property]
status: lean
lean: TopologyByExample.LuzinResolution.Axis.Products.order
---
## Statement

Let $S,T$ be sets of indices. For the
[products $P_S,P_T$ of distinct selected axes](luzin-midpoint-axis-products.md)
the following are equivalent.

1. $S\subseteq T$.
2. $P_S$ embeds in $P_T$.
3. $P_S$ is homeomorphic to a retract of $P_T$.
4. There is a continuous surjection $P_T\to P_S$.

## Proof

If $S\subseteq T$, the coordinate projection has a continuous section
obtained by fixing the unused coordinates. This gives the retraction,
embedding and surjection.

If $j\in S\setminus T$, every map $P_S\to P_T$ is insensitive to
coordinate $j$ by the
[coordinate argument](luzin-midpoint-axis-products.md). It cannot be
injective. Likewise the $j$-th output of a map $P_T\to P_S$ must be
constant, ruling out a surjection. $\blacksquare$

Now assume the [continuum hypothesis](../axioms/ch.md). There is then a
[family of selected axes](luzin-midpoint-axis-family.md) with
$2^{\mathfrak c}$ indices. A homeomorphism $P_S\cong P_T$ gives
inclusion in both directions, so $S=T$. The products $P_S$ are thus
$2^{2^{\mathfrak c}}$ pairwise nonhomeomorphic spaces. Each is
[connected, punctiform and rigid, with the fixed-point property](luzin-midpoint-axis-products.md).
