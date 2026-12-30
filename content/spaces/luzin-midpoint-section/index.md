---
name: Midpoint section of the Luzin resolution
aliases: []
construction: base
requires: [exists-luzin-set]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.LuzinResolution.Midpoint.nontrivial
    lean_proof: TopologyByExample.LuzinResolution.Midpoint.nontrivial required_pos_exists_2d_luzin_2d_set
lean:
  type: TopologyByExample.LuzinResolution.Midpoint.Example required_pos_exists_2d_luzin_2d_set
  module: TopologyByExample.Spaces.LuzinResolution.Midpoint
forms:
  subject: the midpoint section of the Luzin resolution
---
## Definition

Assume the [existence of a Luzin set](../../axioms/exists-luzin-set.md).
Take the [Luzin resolution of a prism](../luzin-resolution/index.md),
with sites [placed throughout an open set](../../theorems/luzin-resolution-placement.md)
as in the [choice of sites](../../theorems/luzin-resolution-orbits.md).
Over each exceptional position $(x,0,0)$ keep just the midpoint
$z_x=0$ of the inserted interval. Keep all other fibres unchanged.
Give this [section](../../theorems/resolved-prism-midpoint-section.md)
the subspace topology.

## Description

This space admits a continuous bijection onto a compact Euclidean
prism. It is [strongly Choquet](strongly-choquet.md),
[perfectly normal](perfectly-normal.md) and
[hereditarily separable](hereditarily-separable.md), yet
[not semimetrizable](semimetrizable.md).

Keeping only the midpoints changes the homotopy theory.
The section is [contractible](contractible.md) and
[locally contractible](locally-contractible.md).
The compact resolution [fails even semilocal contractibility](../luzin-resolution/semilocally-contractible.md).
Both spaces fail [local second countability](locally-second-countable.md)
at every retained exceptional midpoint.

The section has [pointed contractions](pointed-contractions.md)
at every point. Every [homeomorphism](homeomorphism-fixed-point-property.md)
fixes the same distinguished point, but a map towards a deleted fibre
endpoint [has no fixed point](fixed-point-property.md).

The section gives a
[dense nullhomotopic embedding with nonmetrizable image](../../theorems/luzin-resolution-midpoint-sharpness.md).
In particular, the [criterion for maps of Lindelöf $\Sigma$-spaces](../../theorems/resolved-prism-lindelof-sigma.md)
does not extend to all hereditarily Lindelöf domains.
