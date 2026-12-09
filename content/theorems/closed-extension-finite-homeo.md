---
name: A closed extension has a finite homeomorphism group iff the space does
kind: transfer
operator: closed-extension
rule: iff-all
property: finite-homeomorphism-group
status: lean
lean: TopologyByExample.HomeoGroups.closedExtension_finiteHomeo_iff
---
## Statement

$X^+$ has a [finite homeomorphism group](../properties/finite-homeomorphism-group.md) if and only if $X$ does.

## Proof

Restriction to $X$ yields a bijection between $\operatorname{Homeo}(X^+)$ and $\operatorname{Homeo}(X)$. $\blacksquare$
