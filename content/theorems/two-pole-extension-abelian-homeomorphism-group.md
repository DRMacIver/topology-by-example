---
name: A two-pole extension has an abelian homeomorphism group iff the space does
kind: transfer
operator: two-pole-extension
rule: iff-all
property: abelian-homeomorphism-group
status: lean
lean: TopologyByExample.TwoPoleExtension.abelianHomeomorphismGroup_iff
---
## Statement

The [two-pole extension](../operators/two-pole-extension.md) $S(X)$ has an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
if and only if $X$ does.

## Proof

Because the two poles are the only closed points of $S(X)$, restricting to the
[open subspace $X$](two-pole-extension-open-embedding.md) and to the two poles yields a
group isomorphism $\operatorname{Homeo}(S(X)) \cong \operatorname{Homeo}(X) \times S_2$.
Since $S_2$ is abelian, this direct product is abelian if and only if
$\operatorname{Homeo}(X)$ is abelian. $\blacksquare$
