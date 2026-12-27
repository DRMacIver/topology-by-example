---
name: 'Counting a σ-point-finite base in a Baire space'
kind: implication
hypotheses: [sigma-point-finite-base, baire, countable-chain-condition]
conclusion: second-countable
status: lean
lean: TopologyByExample.HasSigmaPointFiniteBase.secondCountable
---
## Statement

A [Baire space](../properties/baire.md) with the
[countable chain condition](../properties/countable-chain-condition.md)
and a [σ-point-finite base](../properties/sigma-point-finite-base.md)
is [second countable](../properties/second-countable.md).

## Proof

Fix a point-finite family in the decomposition and discard the empty
set. The [counting argument for point-finite refinements](baire-ccc-metacompact-implies-lindelof.md)
applies to this family even if it does not cover the space.
Indeed, the closed sets of points lying in at most $n$ members
cover the space. In any nonempty open set choose a smaller nonempty
open set on which the order is bounded, using the Baire property.
Shrink once more by intersecting with all members through a point
of maximal order there. The resulting open set meets only those
finitely many members.

A maximal disjoint collection of such open sets is countable and
has dense union. Every member of the family meets one of them,
so the family is countable. Taking all families gives a countable
base. $\blacksquare$
