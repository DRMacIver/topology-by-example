---
name: Interval fans preserve the closed-point axiom
kind: transfer
operator: interval-fan
rule: all-implies
property: t1
status: lean
lean: TopologyByExample.IntervalFan.t1
---
## Statement

If $X$ is [$T_1$](../properties/t1.md), then so is its
[interval fan](../operators/interval-fan.md) $F(X)$.

## Proof

The trace of any singleton on the base and on each interval has at
most one point, so all these traces are closed. $\blacksquare$
