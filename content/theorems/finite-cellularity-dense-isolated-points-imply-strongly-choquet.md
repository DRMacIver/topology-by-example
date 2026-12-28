---
name: The strong Choquet game with dense isolated points and finite cellularity
kind: implication
hypotheses: [countably-many-regular-open-sets, dense-isolated-points]
conclusion: strongly-choquet
status: lean
lean: TopologyByExample.CountablyManyRegularOpenSets.stronglyChoquet
---
## Statement

A space with [countably many regular open sets](../properties/countably-many-regular-open-sets.md)
and [dense isolated points](../properties/dense-isolated-points.md)
is [strongly Choquet](../properties/strongly-choquet.md).

## Proof

The disjoint open singletons show that there are
[only finitely many isolated points](finite-regular-open-algebra.md).
Respond to each marked neighbourhood by returning it unchanged.
The successive neighbourhoods meet the dense set of isolated points
in a decreasing sequence of nonempty finite sets. Some isolated
point therefore lies in every move. $\blacksquare$
