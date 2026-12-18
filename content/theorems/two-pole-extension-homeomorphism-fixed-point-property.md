---
name: A two-pole extension has the homeomorphism fixed-point property iff the space does
kind: transfer
operator: two-pole-extension
rule: iff-all
property: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.TwoPoleExtension.homeomorphismFixedPointProperty_iff
---
## Statement

The [two-pole extension](../operators/two-pole-extension.md) $S(X)$ has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md)
if and only if $X$ does.

## Proof

*If $X$ has the homeomorphism fixed-point property.* Every self-homeomorphism $h$ of
$S(X)$ restricts to a self-homeomorphism of the
[open subspace $X$](two-pole-extension-open-embedding.md), which fixes some point
$x \in X$; then $h(x) = x$.

*If $S(X)$ has the homeomorphism fixed-point property.* Given a self-homeomorphism $f$ of
$X$, extend $f$ to $S(X)$ by swapping the two poles. The extension has a fixed point,
which cannot be either pole and must therefore lie in $X$ and be fixed by $f$.
$\blacksquare$
