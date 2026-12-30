---
name: Small subspaces realizing prescribed Stone–Čech compactifications
kind: general
concerns: {properties: [countably-compact, compact, t2, countable-tightness, ultranormal]}
status: lean
lean: TopologyByExample.Independence.exists_small_stoneCech
---
## Statement

Suppose $X$ is [compact](../properties/compact.md),
[Hausdorff](../properties/t2.md) and
[countably tight](../properties/countable-tightness.md).
For every nonempty $D\subseteq X$ with $|D|\leq\mathfrak c$ there is a
[countably compact](../properties/countably-compact.md) space
$D\subseteq S\subseteq\overline D$, of size at most $\mathfrak c$, with
$\beta S=\overline D$ via the natural inclusion.
If $X$ is [zero-dimensional](../properties/zero-dimensional.md), one can
take $S$ [ultranormal](../properties/ultranormal.md).

## Proof

Take a [small subspace preserving intersections of closures](small-subspace-preserving-closure-intersections.md).
Disjoint closed subsets of $S$ have disjoint closures in $X$, since a
common closure point would force one in $S$. In the zero-dimensional
case these disjoint compact subsets admit a clopen separator, which
restricts to a separator in $S$.

The extension $\beta S\to X$ of the inclusion has image $\overline D$
by compactness and density. Two distinct points in $\beta S$ have
disjoint closed neighbourhoods. Their traces on $S$ are disjoint
closed sets, so their ambient closures are disjoint. Each image point
belongs to the closure of the corresponding trace by density and
continuity. Thus the extension is injective and hence a homeomorphism
onto its image. $\blacksquare$
