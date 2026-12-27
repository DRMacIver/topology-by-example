---
name: The common fixed point after puncturing
kind: general
concerns:
  properties: [homeomorphism-fixed-point-property]
  spaces: [punctured-gate-space]
status: lean
lean: TopologyByExample.Gate.puncture_fixed_of_local
---
## Statement

Every locally injective continuous surjection of the
[punctured gate space](../spaces/punctured-gate-space/index.md)
onto itself fixes the outer end of the trunk. Its fibre over this
point is a singleton.

## Proof

The punctured space is open in the gate space. Having
[two branches](two-branches-fixed-point.md) at a point is unchanged
on passing to an open neighbourhood, since one can shorten the
branches. The [outer end](gate-space-free-end.md) therefore remains
the unique point without two branches. $\blacksquare$
