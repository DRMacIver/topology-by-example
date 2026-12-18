---
name: Coherence of a private sequence extension forces unique sequential limits
kind: transfer
operator: finite-leaf-extension
clauses:
  - [~arg1.t1, ~result.coherent, arg1.unique-sequential-limits]
status: lean
lean: TopologyByExample.FiniteLeafExtension.uniqueLimits_of_coherent
lean_proof: "fun h k ↦ @TopologyByExample.FiniteLeafExtension.uniqueLimits_of_coherent X _ h k"
---
## Statement

If $X$ is [$T_1$](../properties/t1.md) and its
[private sequence extension](../operators/finite-leaf-extension.md)
is [coherent](../properties/coherent.md), then $X$ has
[unique sequential limits](../properties/unique-sequential-limits.md).

## Proof

If $x_n$ converges to distinct points $a,b$ in $X$, the sequence
$d(x_n,n)$ converges to both points in the extension. Indeed it
eventually lies over each neighbourhood of either limit and avoids
every finite set eventually. Its range together with either limit is
compact and is saturated because the extension is
[$T_1$](finite-leaf-extension-basis.md). The two compact sets intersect
in the range alone, which is infinite and discrete. This contradicts
coherence. $\blacksquare$
