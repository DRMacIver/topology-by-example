---
name: "Finite cellularity bounds continuous real images"
kind: implication
hypotheses: [countably-many-regular-open-sets]
conclusion: functionally-countable
status: lean
lean: TopologyByExample.CountablyManyRegularOpenSets.functionallyCountable
---
## Statement

Every space with [countably many regular open sets](../properties/countably-many-regular-open-sets.md)
is [functionally countable](../properties/functionally-countable.md).

## Proof

In fact every continuous map to a Hausdorff space has finite range.
The space has only [finitely many irreducible components](finite-regular-open-algebra.md).
Each component is sent to a single point, since disjoint neighbourhoods
of distinct values would pull back to disjoint nonempty relatively open
sets in that component. $\blacksquare$
