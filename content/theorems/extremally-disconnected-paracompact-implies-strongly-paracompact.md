---
name: Extremally disconnected paracompact spaces are strongly paracompact
kind: implication
hypotheses: [extremally-disconnected, paracompact]
conclusion: strongly-paracompact
status: lean
lean: TopologyByExample.stronglyParacompact_of_extremallyDisconnected_paracompact
---
## Statement

Every [extremally disconnected](../properties/extremally-disconnected.md)
[paracompact](../properties/paracompact.md) space is
[strongly paracompact](../properties/strongly-paracompact.md).

## Proof

Refine an arbitrary open cover to a locally finite open cover $(V_i)_{i\in I}$. At a
point $x$, record the finite set $J(x)=\{i:x\in\overline{V_i}\}$.

This set is locally constant. Indeed, some open neighbourhood of $x$ meets only
finitely many $V_i$ and therefore only finitely many closures. Each of these
closures is clopen by extremal disconnectedness, so we may shrink the
neighbourhood to keep membership in all of them constant.

The fibres of $J$ thus partition the space into open sets. A fibre on which
$J=S$ meets only the $V_i$ for $i\in S$. Intersect each $V_i$ with the
fibres. The resulting open refinement is star-finite because each nonempty
member meets only members in its own fibre, where there are at most $|S|$
nonempty members. $\blacksquare$
