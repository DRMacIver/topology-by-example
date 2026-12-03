---
name: Indiscrete tail blow-ups have a closed point
kind: transfer
operator: indiscrete-tail-blowup
clauses:
  - [result.has-closed-point]
status: lean
lean: TopologyByExample.IndiscreteTailBlowUp.hasClosedPoint
---
## Statement

The [indiscrete tail blow-up](../operators/indiscrete-tail-blowup.md) of any
space [has a closed point](../properties/has-closed-point.md).

## Proof

When $X$ has a closed point $x_0$, the glued point $x_0 = 1$ is distinct from
the blown-up endpoint $0$, so its singleton is the preimage of a closed
singleton under the defining retraction and hence closed. Otherwise the
fallback space is a single point, which is closed.
