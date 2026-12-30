---
name: 'Invariant sets meet the common ranges of commuting maps'
kind: general
concerns:
  properties: [compact, t2, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.commonRanges_meets
---
## Statement

Let $(f_i)_{i\in I}$ be a commuting family of continuous self-maps
of a [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
space $X$. Write
$$
A=\bigcap_{i\in I,\ n\ge0} f_i^n(X).
$$
Every nonempty compact set $S$ satisfying $f_i(S)\subseteq S$ for
all $i$ meets $A$. Also, every map commuting with the whole family
sends $A$ into itself.

## Proof

For any finite list of the ranges, start at a point of $S$ and
apply the corresponding powers in succession. The result is in
$S$. It also belongs to each of the listed ranges, since
commutativity lets us take any one power last. All the ranges are
closed by compactness and the Hausdorff property. Compactness of
$S$ now gives a point in $S\cap A$.

If $g$ commutes with every $f_i$, then $g(f_i^n(x))=f_i^n(g(x))$.
Hence $g$ preserves every range in the intersection.
$\blacksquare$
