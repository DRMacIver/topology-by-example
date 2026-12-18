---
name: Unions of ultrafilter limits in finite lower Vietoris hyperspaces
kind: general
status: lean
lean: TopologyByExample.FiniteLower.common_ultra
concerns:
  operators: [finite-lower]
  properties: [coherent]
---
## Statement

If an ultrafilter on the [finite lower Vietoris hyperspace](../operators/finite-lower.md)
converges to $A$ and $B$, it has a limit lying in every neighbourhood
of each of them.

## Proof

The image of the ultrafilter under the diagonal map converges to
$(A,B)$. Applying the [continuous union map](finite-lower-coherent.md)
recovers the original ultrafilter, so it converges to $A\cup B$.
Every open set containing $A$ or $B$ contains this union. $\blacksquare$
