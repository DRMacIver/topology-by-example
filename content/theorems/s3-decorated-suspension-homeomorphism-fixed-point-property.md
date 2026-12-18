---
name: "$S_3$-decorated suspensions have the homeomorphism fixed-point property"
kind: transfer
operator: s3-decorated-suspension
clauses:
  - [result.homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.DecoratedSuspension.s3DecoratedSuspension_hfpp
---
## Statement

Every [$S_3$-decorated suspension](../operators/s3-decorated-suspension.md) has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

The points $p$ and $q_0$ are the only closed points of $S_{S_3}(X)$, and among them $q_0$ is
distinguished by having at least one adjoined point specialising to it while $p$ does not.
Hence every self-homeomorphism of $S_{S_3}(X)$ fixes $p$. $\blacksquare$
