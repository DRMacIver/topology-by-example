---
name: 'Factor copies inside every neighbourhood of a marked layer'
kind: general
concerns:
  properties: [homogeneous, locally-hausdorff, nowhere-locally-compact]
status: lean
lean: TopologyByExample.OrderedCantorPairs.Layer.retract
---
## Statement

Use the [marked layer](marked-layer-homogeneous.md) in $K^I$
with any infinite index set and without the transitivity assumption.
Every neighbourhood of a point in this layer contains the image of a
continuous map from $K$ with a continuous left inverse defined on the
entire layer.

## Proof

Given $x$ in the layer, a neighbourhood of $x$ contains a basic
relative cylinder restricting only finitely many coordinates.
Choose an unrestricted coordinate $i$. Keep the other entries of $x$
fixed and let the $i$th entry range through $K$. This changes at most
one entry, so it preserves countable support and leaves infinitely
many marked entries. The resulting map is continuous, has image in
the neighbourhood, and has the $i$th projection for a left inverse. $\blacksquare$
