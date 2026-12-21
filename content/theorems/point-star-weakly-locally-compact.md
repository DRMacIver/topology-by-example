---
name: Compact neighbourhoods in a star of compact spaces
kind: transfer
operator: point-star
clauses:
  - [~arg1.compact, result.weakly-locally-compact]
status: lean
lean: TopologyByExample.PointStar.weaklyLocallyCompact
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.PointStar.weaklyLocallyCompact"
---
## Statement

The [star of pointed copies](../operators/point-star.md) of a
[compact space](../properties/compact.md) is
[weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

A branch is the continuous image of a compact space. Its union with
the singleton of the hub is compact and open, giving a compact
neighbourhood of every point on the branch. At the hub use the
singleton itself. $\blacksquare$
