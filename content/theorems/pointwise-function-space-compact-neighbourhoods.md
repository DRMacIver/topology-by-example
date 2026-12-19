---
name: Compact neighbourhoods force a finite domain or compact target
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.completely-regular, ~arg1.t1, ~arg2.path-connected, ~result.weakly-locally-compact, arg1.finite, arg2.compact]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.finite_or_compact_of_weaklyLocallyCompact
---
## Statement

If $X$ is [completely regular](../properties/completely-regular.md)
and [$T_1$](../properties/t1.md), $Y$ is [path connected](../properties/path-connected.md)
and $C_p(X,Y)$ is [weakly locally compact](../properties/weakly-locally-compact.md),
then $X$ is [finite](../properties/finite.md) or $Y$ is
[compact](../properties/compact.md).

## Proof

Suppose $Y$ is noncompact. Then $Y$ is nonempty, so $C_p(X,Y)$ contains
a constant function. Weak local compactness
[precludes nowhere local compactness](nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact.md)
in a nonempty space. The [unused coordinate argument](pointwise-function-space-nowhere-locally-compact.md)
therefore forces $X$ to be finite. $\blacksquare$
