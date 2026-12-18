---
name: "An asymmetric suspension has a torsion homeomorphism group iff the space does"
kind: transfer
operator: asymmetric-suspension
rule: iff-all
property: torsion-homeomorphism-group
status: lean
lean: TopologyByExample.DecoratedSuspension.torsionHomeomorphismGroup_iff
---
## Statement

The asymmetric suspension [asymmetric suspension](../operators/asymmetric-suspension.md) $S_{\mathrm{asym}}(X)$ has a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md) if and only
if $X$ does.

## Proof

Restriction to $X$ and the finite adjoined poset yields $\operatorname{Homeo}(S_{\mathrm{asym}}(X)) \cong \operatorname{Homeo}(X)$. Because the second
factor is finite, every element of the product has finite order if and only if every
element of $\operatorname{Homeo}(X)$ has finite order. $\blacksquare$
