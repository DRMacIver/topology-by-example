---
name: Connected fibres of monotone inverse-limit projections
kind: general
status: lean
lean: TopologyByExample.SequentialInverseLimit.hasConnectedFibers_projection
references:
  - {source: nadler-continuum-theory, locator: "8.46–8.47, p. 137"}
---
## Statement

Let $(X_n,f_n)$ be an inverse sequence of compact Hausdorff spaces with
surjective bonding maps whose fibres are connected. Every coordinate
projection of the inverse limit has connected fibres. The empty set
counts as connected.

## Proof

Consider a nonempty fibre of the $n$th projection and choose a point $x$
in it. Fix the coordinates $x_0,\ldots,x_n$. At each subsequent index,
restrict to the preimage of the preceding restriction under the bonding
map. These restrictions are compact, nonempty and connected: use
surjectivity for nonemptiness and the
[connected-preimage theorem](closed-monotone-map-connected-preimages.md)
for connectedness. Their inverse limit is
[connected](sequential-inverse-limit-connected.md).
Its continuous coordinate-inclusion image is exactly the chosen fibre.
An empty fibre is connected by convention. $\blacksquare$
