---
name: How homeomorphisms act on the two coordinates
status: lean
lean: TopologyByExample.ColourGraph.homeomorphism_coordinates
order: 140
---
## Statement

For every homeomorphism $e$ of the graph there is a homeomorphism
$H$ of $D$ such that the first coordinate of $e(d,t)$ is $H(d)$.
Inside each nonempty open part of $D$ there is a smaller nonempty
open part on which a single homeomorphism $G$ of the interval
describes the second coordinate as $G(t)$.

## Proof

Apply the [factor recovery argument](../../../theorems/dense-colour-graph-recovers-factors.md)
to $e$. The base is a zero-dimensional Baire P-space and every
[colour is dense](dense-colours.md). In the proof one can start
the local factorization inside any specified nonempty horizontal
open set. The inverse on a smaller part shows that the original
vertical factor is a homeomorphism. $\blacksquare$
