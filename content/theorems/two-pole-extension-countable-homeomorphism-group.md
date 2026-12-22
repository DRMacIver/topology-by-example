---
name: A two-pole extension has a countable homeomorphism group iff the space does
kind: transfer
operator: two-pole-extension
rule: iff-all
property: countable-homeomorphism-group
status: lean
lean: TopologyByExample.TwoPoleExtension.countableHomeomorphismGroup_iff
---
## Statement

The [two-pole extension](../operators/two-pole-extension.md) $S(X)$ has a
[countable homeomorphism group](../properties/countable-homeomorphism-group.md)
if and only if $X$ does.

## Proof

Because the two poles are the only closed points of $S(X)$, every self-homeomorphism of
$S(X)$ permutes the poles and restricts to a self-homeomorphism of the
[open subspace $X$](two-pole-extension-open-embedding.md), and every such pair extends
uniquely to a self-homeomorphism of $S(X)$. Thus
$\operatorname{Homeo}(S(X)) \cong \operatorname{Homeo}(X) \times S_2$, which is
countable if and only if $\operatorname{Homeo}(X)$ is countable. $\blacksquare$
