---
name: A KC space with coherent cofinite-point extension is anticompact
kind: transfer
operator: cofinite-point
clauses:
  - [~arg1.kc-space, ~result.coherent, arg1.anticompact]
lean_proof: "fun _ ↦ TopologyByExample.CofinitePoint.anticompact_of_coherent"
status: lean
lean: TopologyByExample.CofinitePoint.anticompact_of_coherent
---
## Statement

If $X$ is [KC](../properties/kc-space.md) and its
[cofinite-point extension](../operators/cofinite-point.md) is
[coherent](../properties/coherent.md), then $X$ is
[anticompact](../properties/anticompact.md).

## Proof

Write $p$ for the new point. Since $X$ is KC, singletons are closed,
so the [extension is T₁](cofinite-point-t1.md) and all its subsets
are saturated. Let $K$ be compact in $X$ and take any $A\subseteq K$.
Both $K$ and $A\cup\{p\}$ are compact in the extension, the latter
because every neighbourhood of $p$ omits only finitely many points.
By coherence their intersection $A$ is compact, hence compact in $X$
and therefore closed in $X$. Thus every subset of $K$ is closed in $K$,
so $K$ is discrete. Being compact, it is finite. $\blacksquare$
