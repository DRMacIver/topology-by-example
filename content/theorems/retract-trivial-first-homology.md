---
name: Vanishing of first homology passes to retracts
kind: general
concerns:
  properties: [trivial-first-homology]
status: lean
lean: TopologyByExample.trivialFirstHomology_of_retract
---
## Statement

If the [first integral homology group](../properties/trivial-first-homology.md)
of a space vanishes, so does that of each retract.

## Proof

The retraction induces a surjection on first homology, since the map
induced by inclusion is a right inverse. $\blacksquare$
