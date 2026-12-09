---
name: A closed extension is rigid iff the space is
kind: transfer
operator: closed-extension
rule: iff-all
property: rigid
status: lean
lean: TopologyByExample.HomeoGroups.closedExtension_rigid_iff
---
## Statement

$X^+$ is [rigid](../properties/rigid.md) if and only if $X$ is rigid.

## Proof

Since every autohomeomorphism of $X^+$ fixes the adjoined point $p$, restriction to the closed subspace $X$ gives an isomorphism $\operatorname{Homeo}(X^+) \cong \operatorname{Homeo}(X)$. $\blacksquare$
