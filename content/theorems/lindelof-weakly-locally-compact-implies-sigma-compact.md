---
name: Weakly locally compact Lindelöf spaces are σ-compact
kind: implication
hypotheses: [lindelof, weakly-locally-compact]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.sigmaCompactSpace_of_lindelofSpace_of_weaklyLocallyCompactSpace
cross_ids:
  pi-base: [T000005, T000053, T000237]
---
## Statement

Every Lindelöf [weakly locally compact](../properties/weakly-locally-compact.md)
space is [σ-compact](../properties/sigma-compact.md).

## Proof

Let $X$ be Lindelöf and weakly locally compact. For each $x \in X$ choose a
compact set $K_x$ and an open set $U_x$ with $x \in U_x \subseteq K_x$. The
open sets $U_x$, $x \in X$, cover $X$, so countably many of them,
$U_{x_0}, U_{x_1}, \dots$, cover $X$. Then
$X = \bigcup_n U_{x_n} \subseteq \bigcup_n K_{x_n}$, so $X$ is the union of
the countably many compact sets $K_{x_n}$. (If $X$ is empty, it is the union of
the empty set taken countably many times.) $\blacksquare$
