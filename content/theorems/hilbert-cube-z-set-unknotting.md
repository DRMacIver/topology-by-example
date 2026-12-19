---
name: Z-set unknotting in the Hilbert cube
kind: general
concerns:
  properties: [compact, metrizable]
status: lean
lean: TopologyByExample.Unknot.extend_homeomorph
---
## Statement

Every homeomorphism between two [Z-sets](hilbert-cube-z-set-approximation.md)
of the [Hilbert cube](../spaces/hilbert-cube/index.md) extends to a
homeomorphism of the cube.

## Proof

Write $A,B\subseteq Q$ for the two Z-sets and $g\colon A\to B$ for the
homeomorphism. By [approximation on Z-sets](hilbert-cube-z-set-approximation.md)
with no coordinates constrained, some homeomorphism $a$ of $Q$ restricts
on $A$ to an arbitrarily close approximation to $g$. The image $a(A)$
is again a Z-set by conjugating the maps that avoid $A$.

Choose the approximation close enough to apply
[controlled unknotting](hilbert-cube-controlled-unknotting.md) to the two
embeddings $a|_A$ and $g$ into $Q$, taking the whole group for the
neighbourhood of the identity. This gives a homeomorphism $b$ of $Q$
with $b\circ a|_A=g$, so $b\circ a$ is the required extension.
$\blacksquare$
