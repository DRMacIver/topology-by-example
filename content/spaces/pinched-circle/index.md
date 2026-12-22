---
name: Pinched Hawaiian earring over the circle
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.EarringTorus.PinchedCircle.pathConnected
    lean_proof: TopologyByExample.EarringTorus.PinchedCircle.pathConnected.nonempty
lean:
  type: TopologyByExample.EarringTorus.PinchedCircle
  module: TopologyByExample.Spaces.EarringTorus.PinchedCircle
forms:
  subject: the pinched Hawaiian earring over the circle
---
## Definition

Let $I=[0,1]$ and let $E$ be the [Hawaiian earring](../hawaiian-earring/index.md)
with common point $o$. Write $a(t)=\exp(2\pi i t)$ for one turn around
the [circle](../circle/index.md). Take the quotient $X$ of
$$
S^1\sqcup(I\times I)\sqcup(I\times E)
$$
by the identifications
$$
c(0,t)=a(t),\qquad c(r,1)=c(r,0),\qquad
d(t,o)=c(1,t),\qquad d(1,z)=c(1,0),
$$
where $c$ and $d$ denote the maps from the second and third summands.
The square forms a collar with free rim $b(t)=c(1,t)$.
Each $b(t)$ for $0\le t<1$ carries an earring, and the last earring
collapses to $b(0)$. The projection $p$ fixing $S^1$ and sending
$c(r,t)$ and $d(t,z)$ to $a(t)$ is continuous by the quotient topology.

## Description

The space has [finitely many homeomorphism orbits](finitely-many-orbits.md).
It [deforms onto the original circle](semilocally-contractible.md).
In particular it is [aspherical](aspherical.md), although the pinch
has [no simply connected neighbourhood](weakly-locally-simply-connected.md).
