---
name: 'The exterior component of an open set near a plane continuum'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.Carrier.exterior_properties
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md).
Take $H>4$
with $K\subseteq B(0,H)$. Suppose $W\subseteq U_1$ is open, where
$U_t=\{z:\operatorname{dist}(z,K)<t\}$. Write $o=4H$ and let $E(W)$
be the component of $\mathbb C\setminus W$ containing $o$.
Then $E(W)$ is closed with bounded complement, and
$$
 \partial E(W)\subseteq\overline W.
$$

## Proof

The complement of $W$ is closed, and the closure of a connected set
is connected. This gives closedness of the component. All points
of modulus at least $4H$ can be joined to $o$ by circular arcs and
radial segments outside $W$. This bounds the complement of $E(W)$.

If $z\in E(W)\setminus\overline W$, a disc about $z$ misses $W$.
The union of the disc and the component is connected and misses $W$,
so the entire disc belongs to the component. Thus $z$ is an interior
point. $\blacksquare$
