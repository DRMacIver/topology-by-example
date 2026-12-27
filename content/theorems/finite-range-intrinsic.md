---
name: Recognizing evaluations by their singletons
kind: general
concerns:
  properties: [t2, metrizable]
  spaces: [finite-range-evaluations]
status: lean
lean: TopologyByExample.BingFunctions.isGδ_singleton_iff
---
## Statement

If $A$ is infinite, a point of the
[finite-range function space](../spaces/finite-range-evaluations/index.md)
$X_A$ has a $G_\delta$ singleton if and only if it lies outside $D_A$.

## Proof

*Outside $D_A$*, take balls of radii decreasing to zero in the open
metrizable [complement](finite-range-closed.md).

*At $e_a$*, each open neighbourhood contains a tube restricting
only finitely many coordinates. For countably many such tubes all
the restrictions together use at most countably many coordinates.
The power set of $A$ is uncountable by Cantor's theorem. Change a
single unrestricted coordinate of $e_a$ to the opposite binary
value to get a second point in all the tubes. $\blacksquare$
