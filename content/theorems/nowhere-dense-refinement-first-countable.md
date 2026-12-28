---
name: First countability in the α-topology with dense isolated points
kind: transfer
operator: nowhere-dense-refinement
clauses:
  - [~arg1.first-countable, ~arg1.dense-isolated-points, result.first-countable]
status: lean
lean: TopologyByExample.NowhereDenseRefinement.firstCountable
lean_proof: fun _ ↦ TopologyByExample.NowhereDenseRefinement.firstCountable
---
## Statement

If a [first countable](../properties/first-countable.md) space has
[dense isolated points](../properties/dense-isolated-points.md), then
its [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
is first countable.

## Proof

Let $D$ be the set of isolated points, which is open and dense.
From each member of a countable open neighbourhood base at $x$
remove all points outside $D$ other than $x$. The removed set
is nowhere dense since it is contained in the complement of $D$.

These refined sets form a neighbourhood base. Indeed, for a basic
neighbourhood $U\setminus E$ of $x$ choose an original base member
inside $U$. Its trimmed version is contained in $U\setminus E$,
since the nowhere dense set $E$ misses every isolated point and
also misses $x$. $\blacksquare$
