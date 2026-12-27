---
name: Hausdorff quotients by closed equivalence relations
kind: general
concerns:
  properties: [compact, t2]
status: lean
lean: TopologyByExample.t2Space_of_closed_relation
---
## Statement

The quotient of a compact Hausdorff space $X$ by a closed equivalence
relation $R\subseteq X\times X$ is Hausdorff.

## Proof

For closed $F\subseteq X$, its saturation is the second projection of
$R\cap(F\times X)$, hence compact and closed. Thus the quotient map is
closed. Distinct fibres are disjoint closed sets, so normality gives
disjoint open neighbourhoods of them. Removing the saturation of each
complement leaves disjoint saturated open neighbourhoods. $\blacksquare$
