---
name: Attaching an interval to a dendrite
kind: general
status: lean
lean: TopologyByExample.DendriteTheory.ArcAttachment.dendriteSpace
references:
- source: nadler-continuum-theory
  locator: 10.35–10.37, pp. 180–182
---
## Statement

Let $X$ be a [dendrite](dendrite-hereditary-unicoherence.md) and $p\in X$.
The subspace
$$A_p(X)=\{(x,t)\in X\times I:t=0\text{ or }x=p\}$$
is a dendrite.

## Proof

The two closed pieces $X\times\{0\}$ and $\{p\}\times I$ meet at
$(p,0)$. Their union is nonempty, compact, connected and metrizable.
The natural map from the disjoint union $X\sqcup I$ onto $A_p(X)$ is a
continuous surjection from a compact locally connected space. Its image is
[locally connected](compact-locally-connected-image.md).

Each piece is hereditarily unicoherent. If a connected subset meets both
pieces, its connectedness forces it to contain their common point.
Its trace on either closed piece is connected: any separation of that trace
would extend to a separation of the original subset by placing the other
piece on the side containing the common point. For two intersecting compact
connected subsets, their intersections inside each piece are therefore
connected. If both of these intersections are nonempty, both contain the
common point. Thus their union is connected. The attachment is hereditarily
unicoherent, hence a dendrite by the
[characterization of dendrites](dendrite-hereditary-unicoherence.md).
$\blacksquare$
