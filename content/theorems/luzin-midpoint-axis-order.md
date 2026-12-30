---
name: 'Embedding and quotient orders of products of selected axes'
kind: general
concerns:
  properties: [connected, punctiform, rigid, fixed-point-property]
status: lean
lean: TopologyByExample.LuzinResolution.Axis.Products.order
---
## Statement

For [products of distinct selected axes](luzin-midpoint-axis-products.md)
the following are equivalent.

1. $S\subseteq T$.
2. $P_S$ embeds in $P_T$.
3. $P_S$ is homeomorphic to a retract of $P_T$.
4. There is a continuous surjection $P_T\to P_S$.

In particular, [CH](../axioms/ch.md) gives
$2^{2^{\mathfrak c}}$ pairwise nonhomeomorphic connected,
punctiform, rigid spaces with the fixed-point property.

## Proof

If $S\subseteq T$, the coordinate projection has a continuous section
obtained by fixing the unused coordinates. This gives the retraction,
embedding and surjection.

If $j\in S\setminus T$, every map $P_S\to P_T$ is insensitive to
coordinate $j$ by the
[coordinate argument](luzin-midpoint-axis-products.md). It cannot be
injective. Likewise the $j$-th output of a map $P_T\to P_S$ must be
constant, ruling out a surjection.

A homeomorphism would give inclusion in both directions. Under CH
the [family of axes](luzin-midpoint-axis-incomparable.md) has
$2^{\mathfrak c}$ indices, giving the stated number of distinct
products by taking all subsets of this index set.
$\blacksquare$
