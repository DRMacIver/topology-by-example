---
name: Extremally disconnected semiregular spaces are zero-dimensional
kind: implication
hypotheses: [extremally-disconnected, semiregular]
conclusion: zero-dimensional
status: lean
lean: TopologyByExample.zeroDimensionalSpace_of_extremallyDisconnected_of_semiregularSpace
cross_ids:
  pi-base: [T000393]
---
## Statement

Every [extremally disconnected](../properties/extremally-disconnected.md)
[semiregular](../properties/semiregular.md) space is
[zero-dimensional](../properties/zero-dimensional.md).

## Proof

Let $X$ be extremally disconnected and semiregular. We show that every regular
open set $V$ is closed. Since $X$ is extremally disconnected, $\overline{V}$ is
open, so $V = \operatorname{int} \overline{V} = \overline{V}$, which is closed. So
the regular open sets, which form a base since $X$ is semiregular, are open and
closed, and the open and closed sets form a base. $\blacksquare$
