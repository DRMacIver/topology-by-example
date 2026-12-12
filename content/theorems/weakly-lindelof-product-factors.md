---
name: The factors of a nonempty weakly Lindelöf product are weakly Lindelöf
kind: transfer
operator: product
clauses:
  - [~result.weakly-lindelof, arg1.weakly-lindelof]
  - [~result.weakly-lindelof, arg2.weakly-lindelof]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.WeaklyLindelofSpace.factors
---
## Statement

If $X$ and $Y$ are nonempty and $X \times Y$ is
[weakly Lindelöf](../properties/weakly-lindelof.md), then $X$ and $Y$ are
weakly Lindelöf.

## Proof

Each projection is a continuous surjection. Pull back an open cover of
either factor along its projection and choose countably many inverse images
with dense union. The corresponding cover members have dense union since
the inverse image of every nonempty open set in the factor is nonempty
and open. $\blacksquare$
