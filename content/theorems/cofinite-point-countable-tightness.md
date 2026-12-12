---
name: Countable tightness of a cofinite-point extension
kind: transfer
operator: cofinite-point
rule: iff-all
property: countable-tightness
status: lean
lean: TopologyByExample.CofinitePoint.tight_iff
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ has [countable tightness](../properties/countable-tightness.md) if and only if $X$ does.

## Proof

Let $p$ be the extra point. If $p$ is in the closure of an infinite set,
any injective sequence in that set converges to $p$. For a finite set,
its closure is the union of the closures of its singletons, so a constant
sequence suffices.

Thus a countable subset suffices at $p$. At points of $X$ one can first
intersect the given set with the open subspace $X$. Conversely, countable
tightness passes to subspaces. $\blacksquare$
