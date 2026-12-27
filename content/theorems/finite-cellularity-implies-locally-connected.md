---
name: "Local connectedness from finite cellularity"
kind: implication
hypotheses: [countably-many-regular-open-sets]
conclusion: locally-connected
status: lean
lean: TopologyByExample.CountablyManyRegularOpenSets.locallyConnected
---
## Statement

Every space with [countably many regular open sets](../properties/countably-many-regular-open-sets.md)
is [locally connected](../properties/locally-connected.md).

## Proof

Every open subspace has only [finitely many irreducible components](finite-regular-open-algebra.md),
since a disjoint family of nonempty open sets in it is also such a
family in the whole space. Each irreducible component is connected,
so it lies in a single connected component. The complement of any
connected component in the open subspace is therefore a finite union
of relatively closed irreducible components. Thus the components of
each open set are open. $\blacksquare$
