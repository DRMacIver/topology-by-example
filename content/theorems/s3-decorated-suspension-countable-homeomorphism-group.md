---
name: "An $S_3$-decorated suspension has a countable homeomorphism group iff the space does"
kind: transfer
operator: s3-decorated-suspension
rule: iff-all
property: countable-homeomorphism-group
status: lean
lean: TopologyByExample.DecoratedSuspension.countableHomeomorphismGroup_iff
---
## Statement

The $S_3$-decorated suspension [$S_3$-decorated suspension](../operators/s3-decorated-suspension.md) $S_{S_3}(X)$ has a
[countable homeomorphism group](../properties/countable-homeomorphism-group.md) if and
only if $X$ does.

## Proof

Because every self-homeomorphism preserves the open subspace $X$ and acts by an order
automorphism on the finite adjoined poset, $\operatorname{Homeo}(S_{S_3}(X)) \cong \operatorname{Homeo}(X) \times S_3$. Hence
$\operatorname{Homeo}(S_{S_3}(X))$ is countable if and only if $\operatorname{Homeo}(X)$
is countable. $\blacksquare$
