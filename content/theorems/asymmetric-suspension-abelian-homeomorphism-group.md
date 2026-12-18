---
name: "An asymmetric suspension has an abelian homeomorphism group iff the space does"
kind: transfer
operator: asymmetric-suspension
rule: iff-all
property: abelian-homeomorphism-group
status: lean
lean: TopologyByExample.DecoratedSuspension.asymmetricSuspension_abelian_iff
---
## Statement

The asymmetric suspension [asymmetric suspension](../operators/asymmetric-suspension.md) $S_{\mathrm{asym}}(X)$ has an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md) if and only
if $X$ does.

## Proof

Restriction to $X$ gives a group isomorphism $\operatorname{Homeo}(S_{\mathrm{asym}}(X)) \cong \operatorname{Homeo}(X)$, so $\operatorname{Homeo}(S_{\mathrm{asym}}(X))$
is abelian if and only if $\operatorname{Homeo}(X)$ is abelian. $\blacksquare$
