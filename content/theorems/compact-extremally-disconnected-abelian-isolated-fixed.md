---
name: Fixed isolated points in compact extremally disconnected spaces
kind: implication
hypotheses: [abelian-homeomorphism-group, compact, extremally-disconnected, has-isolated-point, ~has-closed-point]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.AbelianHomeomorphismGroup.hfpp_extremallyDisconnected
---
## Statement

A [compact](../properties/compact.md),
[extremally disconnected](../properties/extremally-disconnected.md)
space with an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md),
an [isolated point](../properties/has-isolated-point.md) and no
[closed point](../properties/has-closed-point.md) has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Let $p$ be isolated and $f$ a homeomorphism. By compactness there
is a minimal nonempty closed set in $\overline{\{p\}}$. Indeed,
every decreasing chain of nonempty closed subsets has nonempty
intersection. This minimal set has two distinct points $y,z$ since
there are no closed points. Both have the whole minimal set as
their closure, so interchanging them is a homeomorphism. As $f$
commutes with this transposition it preserves the pair.

Now $f(y)$ lies in both $\overline{\{p\}}$ and
$\overline{\{f(p)\}}$. The first closure is open by extremal
disconnectedness and therefore contains $f(p)$. But $f(p)$ is
isolated, so it must equal $p$. $\blacksquare$
