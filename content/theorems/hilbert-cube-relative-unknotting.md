---
name: Relative Z-set unknotting in the Hilbert cube
kind: general
concerns:
  properties: [compact, metrizable]
status: lean
lean: TopologyByExample.Unknot.relative_unknotting
---
## Statement

Let $A$ be a [Z-set](hilbert-cube-z-set-approximation.md) in the
[Hilbert cube](../spaces/hilbert-cube/index.md) $Q$ and let $K$ be compact.
Given a neighbourhood of the identity in the homeomorphism group of $Q$,
any two sufficiently uniformly close Z-embeddings $f,g\colon K\to Q$
whose images miss $A$ satisfy $h\circ f=g$ for some homeomorphism $h$
in that neighbourhood fixing $A$ pointwise. Closeness in the group is
uniform on both maps and inverses.

## Proof

The union of two Z-sets is a Z-set. First choose a map near the identity
avoiding the first set. Its compact image has a neighbourhood disjoint
from that set. Compose with a map avoiding the second set and sufficiently
close to the identity to keep the image inside the neighbourhood.

Extend both embeddings to the disjoint sum $K\sqcup A$ by the inclusion
on $A$. Each extension is a continuous injection from a compact space to
a Hausdorff space and has Z-set image. Their uniform distance is unchanged.
Apply [controlled unknotting](hilbert-cube-controlled-unknotting.md) to
the extended embeddings. The resulting homeomorphism agrees with the
identity on $A$. $\blacksquare$
