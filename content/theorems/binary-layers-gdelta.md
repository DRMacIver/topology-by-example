---
name: Closed sets on binary layers
kind: general
concerns: {properties: [gdelta-space, perfectly-normal]}
status: lean
lean: TopologyByExample.PrefixLayers.Diagram.closed_gdelta
---
## Statement

If $K$ is [perfectly normal](../properties/perfectly-normal.md), every closed set in the
[binary layer construction](binary-layers-compact.md) is a $G_\delta$.
Compactness of $K$ is unnecessary.

## Proof

Fix a closed set $F$. Delete all tips outside $F$. The remaining set
is open, since each tip has a neighbourhood containing no other tip.
In one layer the trace of $F$ is a countable intersection of open sets.
Extend each of these open sets by the complement of the layer, which
is open because the tips can skip any prescribed length. Intersect
all these sets for the countably many layers with the first open set.
The result is $F$. $\blacksquare$
