---
name: Countably compact subsets of completely normal Hausdorff F-spaces
kind: general
concerns:
  properties: [countably-compact, completely-normal, t2, f-space]
status: lean
lean: TopologyByExample.ExtremalTree.finite_of_completelyNormal
---
## Statement

Every [countably compact](../properties/countably-compact.md) subset
of a [completely normal](../properties/completely-normal.md) Hausdorff
[F-space](../properties/f-space.md) is finite.

## Proof

An infinite countably compact subset would contain a
[sequence whose disjoint parts have disjoint closures](functionally-hausdorff-f-space-separated-sequence.md),
since a normal Hausdorff space is functionally Hausdorff.
The [discrete continuum construction](discrete-continuum-with-small-subsets-separated.md)
gives a discrete family indexed by all subsets of $\mathbb N$ in the
closure of the sequence. This contradicts the
[bound from complete normality](complete-normality-discrete-powerset-bound.md).
$\blacksquare$
