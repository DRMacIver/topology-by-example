---
name: Unique sequential limits in a cofinite-point extension
kind: transfer
operator: cofinite-point
clauses:
  - [~result.unique-sequential-limits, arg1.sequentially-discrete]
  - [~arg1.sequentially-discrete, result.unique-sequential-limits]
status: lean
lean: TopologyByExample.SinglePointUnique.cofinitePoint_iff
lean_proof: "⟨TopologyByExample.SinglePointUnique.cofinitePoint_iff.mp, TopologyByExample.SinglePointUnique.cofinitePoint_iff.mpr⟩"
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) of $X$ has [unique sequential limits](../properties/unique-sequential-limits.md) exactly when $X$ is [sequentially discrete](../properties/sequentially-discrete.md).

## Proof

Suppose limits are unique. Then the extension and $X$ are $T_1$, by considering constant sequences. If a sequence in $X$ converges to $x$ without being eventually equal to $x$, we can extract an injective subsequence. At each step choose a term different from $x$ after the sequence has left the finite set of previous choices. This subsequence also converges to the added point, a contradiction.

Conversely, sequential discreteness forces $X$ to be $T_1$ by considering constant sequences, so the [extension is also $T_1$](cofinite-point-t1.md). A sequence with a limit in $X$ has a tail in this open subspace, so it is eventually equal to its limit and cannot have another. The added point is the only other candidate for a limit. $\blacksquare$
