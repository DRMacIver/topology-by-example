---
name: A closed extension has a torsion homeomorphism group iff the space does
kind: transfer
operator: closed-extension
rule: iff-all
property: torsion-homeomorphism-group
status: lean
lean: TopologyByExample.HomeoGroups.closedExtension_torsion_iff
---
## Statement

$X^+$ has a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md) if and only if $X$ does.

## Proof

Restriction to $X$ gives a group isomorphism $\operatorname{Homeo}(X^+) \cong \operatorname{Homeo}(X)$. $\blacksquare$
