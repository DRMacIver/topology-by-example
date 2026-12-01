---
value: false
status: lean
lean: TopologyByExample.NaturalsContinuumPower.no_isolated_point
lean_proof: |
  by
    intro h
    exact TopologyByExample.NaturalsContinuumPower.no_isolated_point h.exists_isOpen_singleton
---
Every basic neighbourhood leaves infinitely many coordinates unrestricted. Changing one such coordinate gives a different point in the neighbourhood. $\blacksquare$
