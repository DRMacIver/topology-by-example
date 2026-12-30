---
name: 'An instantaneous deformation gives a homotopy equivalence after duplication'
kind: general
concerns:
  properties: [contractible]
status: lean
lean: TopologyByExample.BoundaryGerms.Attachment.equivalence
---
## Statement

For [duplication in compact open patches](compact-open-patch-duplication.md),
suppose $H:[0,1]\times M\to M$ is a homotopy with $H_0=\mathrm{id}$
such that $H_t[M]$ misses $i[P]$ for every $t>0$. Then
$\pi:X\to M$ is a homotopy equivalence. In particular $X$ is
[contractible](../properties/contractible.md) whenever $M$ is.

## Proof

Take $g=o\circ H_1$ as the inverse up to homotopy.
The composite $\pi\circ g=H_1$ is homotopic to the identity.

On $X$ set $G_0=\mathrm{id}$ and $G_t=o\circ H_t\circ\pi$
for $t>0$. For every chart $s_K$ one has
$$
G_t\circ s_K=s_K\circ H_t
$$
at all times, since positive times avoid all duplicated points.
This proves continuity even at time zero on each open set
$[0,1]\times s_K[M]$. These sets cover, so $G$ is a homotopy
from the identity to $g\circ\pi$. $\blacksquare$
