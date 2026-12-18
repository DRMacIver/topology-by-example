---
name: A two-pole extension has a torsion homeomorphism group iff the space does
kind: transfer
operator: two-pole-extension
rule: iff-all
property: torsion-homeomorphism-group
status: lean
lean: TopologyByExample.TwoPoleExtension.torsionHomeomorphismGroup_iff
---
## Statement

The [two-pole extension](../operators/two-pole-extension.md) $S(X)$ has a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
if and only if $X$ does.

## Proof

Restricting to the [open subspace $X$](two-pole-extension-open-embedding.md) and the two
poles gives a group isomorphism
$\operatorname{Homeo}(S(X)) \cong \operatorname{Homeo}(X) \times S_2$. Every element of
$S_2$ has order dividing $2$, so every element of the direct product has finite order if
and only if every element of $\operatorname{Homeo}(X)$ has finite order. $\blacksquare$
