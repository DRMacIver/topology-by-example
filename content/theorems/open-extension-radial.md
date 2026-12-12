---
name: Radiality and open extensions
kind: transfer
operator: open-extension
rule: iff-all
property: radial
status: lean
lean: TopologyByExample.OpenExtension.radial_iff
---
## Statement

The [open extension](../operators/open-extension.md) $X^{\triangledown}$ is [radial](../properties/radial.md) if and only if $X$ is radial.

## Proof

Radiality is hereditary. A well-ordered net with terms and limit in a subspace converges there whenever it converges in the ambient space.

For an old point $x$ in the closure of $A$, openness of $X$ gives $x\in\overline{A\cap X}$ in $X$. Use radiality in $X$ to obtain the required well-ordered net. If the new point lies in the closure of $A$, the set $A$ is nonempty, and any constant sequence in $A$ converges to that point. $\blacksquare$
