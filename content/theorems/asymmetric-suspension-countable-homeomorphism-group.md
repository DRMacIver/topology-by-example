---
name: "An asymmetric suspension has a countable homeomorphism group iff the space does"
kind: transfer
operator: asymmetric-suspension
rule: iff-all
property: countable-homeomorphism-group
status: lean
lean: TopologyByExample.DecoratedSuspension.countableHomeomorphismGroup_iff
---
## Statement

The asymmetric suspension [asymmetric suspension](../operators/asymmetric-suspension.md) $S_{\mathrm{asym}}(X)$ has a
[countable homeomorphism group](../properties/countable-homeomorphism-group.md) if and
only if $X$ does.

## Proof

Because every self-homeomorphism preserves the open subspace $X$ and acts by an order
automorphism on the finite adjoined poset, $\operatorname{Homeo}(S_{\mathrm{asym}}(X)) \cong \operatorname{Homeo}(X)$. Hence
$\operatorname{Homeo}(S_{\mathrm{asym}}(X))$ is countable if and only if $\operatorname{Homeo}(X)$
is countable. $\blacksquare$
