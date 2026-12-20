---
name: Finiteness of finite lower Vietoris hyperspaces
kind: transfer
operator: finite-lower
rule: iff-all
property: finite
status: lean
lean: TopologyByExample.FiniteLower.finite_iff
---
## Statement

The [finite lower Vietoris hyperspace](../operators/finite-lower.md)
of $X$ is finite if and only if $X$ is finite.

## Proof

*If $X$ is finite*, it has only finitely many subsets.

*If the hyperspace is finite*, its singletons give an injection
from $X$ into a finite set. $\blacksquare$
