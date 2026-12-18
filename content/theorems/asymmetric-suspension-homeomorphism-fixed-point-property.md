---
name: "Asymmetric suspensions have the homeomorphism fixed-point property"
kind: transfer
operator: asymmetric-suspension
clauses:
  - [result.homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.DecoratedSuspension.asymmetricSuspension_hfpp
---
## Statement

Every [asymmetric suspension](../operators/asymmetric-suspension.md) has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

The points $p$ and $q_0$ are the only closed points of $S_{\mathrm{asym}}(X)$, and among them $q_0$ is
distinguished by having at least one adjoined point specialising to it while $p$ does not.
Hence every self-homeomorphism of $S_{\mathrm{asym}}(X)$ fixes $p$. $\blacksquare$
