---
name: Under $\mathfrak p=\mathfrak c$ the compact F-space size bound holds for countably compact normal spaces
kind: implication
axioms: [pseudo-intersection-number-continuum]
hypotheses: [t2, normal, countably-compact, f-space, cardinality-less-than-2-to-c]
conclusion: finite
status: lean
lean: TopologyByExample.ExtremalTree.finite_of_p_eq
references:
  - source: woods-1976-small-normal-f-spaces
    locator: 'Corollary 2.1, p. 175'
    note: 'under CH, normal countably compact F-spaces are ω-bounded'
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Every [countably compact](../properties/countably-compact.md)
[normal](../properties/normal.md) Hausdorff [F-space](../properties/f-space.md)
of [size less than $2^{\mathfrak c}$](../properties/cardinality-less-than-2-to-c.md)
is finite.

## Proof

A normal Hausdorff space is functionally Hausdorff by Urysohn’s lemma.
If the space were infinite, applying the
[bound for countably compact normal subspaces](countably-compact-normal-subspaces-of-f-spaces.md)
to the whole space would give $|X|\ge 2^{\mathfrak p}=2^{\mathfrak c}$.
$\blacksquare$
