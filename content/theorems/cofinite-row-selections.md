---
name: Compact sets and selection from open sets in cofinite row extensions
kind: transfer
operator: cofinite-row
conditions: [arg1.nonempty]
clauses:
  - [result.compact-bounded]
  - [result.countably-pracompact]
  - [result.selectively-sequentially-pseudocompact]
status: lean
lean: TopologyByExample.CofiniteRow.selectivelySequentiallyPseudocompact
lean_proof: >-
  ⟨TopologyByExample.CofiniteRow.compactBounded,
   TopologyByExample.CofiniteRow.countablyPracompact,
   TopologyByExample.CofiniteRow.selectivelySequentiallyPseudocompact⟩
---
## Statement

The [cofinite row extension](../operators/cofinite-row.md) of any
nonempty space is [compact-bounded](../properties/compact-bounded.md),
[countably pracompact](../properties/countably-pracompact.md) and
[selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md).

## Proof

Choose an original point $x$. The [dense row](cofinite-row-dense-isolated-points.md)
converges to $x$, so the row together with $x$ is a compact set
meeting every nonempty open set.

A sequence of points of the row either has a constant subsequence
or eventually avoids each finite set and hence converges to $x$.
Thus the row witnesses countable pracompactness. Given a sequence
of nonempty open sets, choose a point of the row from each set.
The resulting sequence has a convergent subsequence. $\blacksquare$
