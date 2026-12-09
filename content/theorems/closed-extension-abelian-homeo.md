---
name: A closed extension has an abelian homeomorphism group iff the space does
kind: transfer
operator: closed-extension
rule: iff-all
property: abelian-homeomorphism-group
status: lean
lean: TopologyByExample.HomeoGroups.closedExtension_abelian_iff
---
## Statement

$X^+$ has an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md) if and only if $X$ does.

## Proof

Restriction to $X$ gives a group isomorphism $\operatorname{Homeo}(X^+) \cong \operatorname{Homeo}(X)$. $\blacksquare$
