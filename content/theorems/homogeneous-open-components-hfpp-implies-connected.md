---
name: The homeomorphism fixed-point property on a homogeneous space with open components
kind: implication
hypotheses: [homogeneous, open-components, homeomorphism-fixed-point-property]
conclusion: connected
status: lean
lean: TopologyByExample.HomeoGroups.connected_of_homogeneous_openComponents_hfpp
---
## Statement

A [homogeneous](../properties/homogeneous.md) space with
[open components](../properties/open-components.md) and the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md)
is [connected](../properties/connected.md).

## Proof

If there are at least two components, choose a permutation $\sigma$ of
the components without fixed points. For finitely many components use
one cycle. An infinite set is in bijection with its product with
$\{0,1\}$, where flipping the second coordinate suffices.

Fix a component $C_0$. For every component $C$, homogeneity gives a
homeomorphism of the space carrying one point of $C_0$ to a point of
$C$. Its restriction gives a homeomorphism $g_C\colon C_0\to C$.
On each $C$ use the map $g_{\sigma(C)}\circ g_C^{-1}$. Together
these form a bijection, continuous in both directions because the
components are open. It moves every point, a contradiction.
$\blacksquare$
