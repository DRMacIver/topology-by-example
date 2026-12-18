---
name: A two-pole extension has a finite homeomorphism group iff the space does
kind: transfer
operator: two-pole-extension
rule: iff-all
property: finite-homeomorphism-group
status: lean
lean: TopologyByExample.TwoPoleExtension.finiteHomeomorphismGroup_iff
---
## Statement

The [two-pole extension](../operators/two-pole-extension.md) $S(X)$ has a
[finite homeomorphism group](../properties/finite-homeomorphism-group.md)
if and only if $X$ does.

## Proof

Every point of $X$ lies in every open set containing either pole, so the two poles are
the only closed points of $S(X)$. Every self-homeomorphism of $S(X)$ therefore permutes
the two poles and restricts to a self-homeomorphism of the
[open subspace $X$](two-pole-extension-open-embedding.md). Conversely, every pair
consisting of a self-homeomorphism of $X$ and a permutation of the two poles defines a
self-homeomorphism of $S(X)$. This gives a bijection
$\operatorname{Homeo}(S(X)) \cong \operatorname{Homeo}(X) \times S_2$, so
$\operatorname{Homeo}(S(X))$ is finite if and only if $\operatorname{Homeo}(X)$ is finite.
$\blacksquare$
