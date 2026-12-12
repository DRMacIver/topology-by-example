---
name: The Fréchet–Urysohn property of a cofinite-point extension
kind: transfer
operator: cofinite-point
rule: iff-all
property: frechet-urysohn
status: lean
lean: TopologyByExample.CofinitePoint.frechet_iff
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ has the [Fréchet–Urysohn property](../properties/frechet-urysohn.md) if and only if $X$ does.

## Proof

Let $p$ be the extra point. If $p$ is in the closure of an infinite set,
any injective sequence in that set converges to $p$. For a finite set,
its closure is the union of the closures of its singletons, so a constant
sequence suffices.

For a closure point in the open subspace $X$ apply the Fréchet–Urysohn
property there to the trace of the given set. The converse follows
because the property is hereditary. $\blacksquare$
