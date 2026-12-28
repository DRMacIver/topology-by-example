---
name: Closed partitions of the Katětov extension of a countable space
kind: transfer
operator: katetov-extension
clauses:
  - [~arg1.t2, ~arg1.countable, ~result.sigma-connected, arg1.subsingleton]
status: lean
lean: TopologyByExample.KatetovExtension.subsingleton_of_sigmaConnected
lean_proof: fun ht hc h ↦ @TopologyByExample.KatetovExtension.subsingleton_of_sigmaConnected _ _ ht hc h
---
## Statement

If a [countable](../properties/countable.md)
[Hausdorff](../properties/t2.md) space $X$ has a
[σ-connected](../properties/sigma-connected.md)
[Katětov extension](../operators/katetov-extension.md), then $X$
has [at most one point](../properties/subsingleton.md).

## Proof

Partition the extension into singletons of points of $X$ and the
remainder if nonempty. The singletons are closed since the
[extension is Hausdorff](katetov-extension-t2.md), and the
[remainder is closed](katetov-extension-remainder.md).
This countable closed partition has at most one member. $\blacksquare$
