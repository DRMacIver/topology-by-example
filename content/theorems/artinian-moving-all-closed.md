---
name: Extending every marked closed point
kind: general
concerns:
  properties: [finite, t0, has-closed-point, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.UpperTails.all_sites
---
## Statement

For a [finite space with moving marks](moving-marked-indiscrete-fibres.md)
in which all closed points are marked, one can select all closed points
as sites for [upper tails](artinian-moving-upper-tails.md). The selection
is nonempty, invariant under the given motion and leaves no marked
closed point unselected.

## Proof

The hypotheses include a pair of distinct closed points with a
common generisation. The set of all closed points is invariant
under every homeomorphism. $\blacksquare$
