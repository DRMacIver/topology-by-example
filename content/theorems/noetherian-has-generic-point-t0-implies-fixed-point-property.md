---
name: Noetherian $T_0$ spaces with a generic point have the fixed point property
kind: implication
hypotheses: [noetherian, has-generic-point, t0]
conclusion: fixed-point-property
status: lean
lean: TopologyByExample.fixedPoint_of_noetherian_generic
cross_ids:
  pi-base: [T000682]
---
## Statement

Every [Noetherian](../properties/noetherian.md) [$T_0$](../properties/t0.md)
space with a [generic point](../properties/has-generic-point.md) has the
[fixed point property](../properties/fixed-point-property.md).

## Proof

Let $f$ be a continuous self-map. Among the points $x$ with
$f(x)\in\overline{\{x\}}$, choose one with minimal singleton closure.
The generic point is a candidate, and the descending chain condition
on closed sets ensures minimality can be attained. Continuity gives
$f(f(x))\in\overline{\{f(x)\}}$, so $f(x)$ is also a candidate.
Since its singleton closure lies in that of $x$, minimality gives
equality, and $T_0$ gives $f(x)=x$. $\blacksquare$
