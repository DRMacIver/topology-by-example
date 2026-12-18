---
name: Isolated points of the finite upper hyperspace
kind: transfer
operator: finite-upper
rule: iff-all
property: has-isolated-point
status: lean
lean: TopologyByExample.FiniteUpper.isolated_iff
---
## Statement

The [finite upper hyperspace](../operators/finite-upper.md) has an
isolated point if and only if $X$ does.

## Proof

A box $\Box U$ contains exactly one point if and only if $U$ contains
exactly one point, since it contains the singleton of every point of $U$.
The open boxes form a basis. $\blacksquare$
