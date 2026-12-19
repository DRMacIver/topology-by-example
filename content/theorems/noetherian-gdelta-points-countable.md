---
name: Noetherian spaces with $G_\delta$ points are countable
kind: general
concerns:
  properties: [noetherian, gdelta-points, countable]
status: lean
lean: TopologyByExample.HereditarilyParacompactSpace.countable_of_gdelta
---
## Statement

Every [Noetherian](../properties/noetherian.md) space with
[$G_\delta$ points](../properties/gdelta-points.md) is
[countable](../properties/countable.md).

## Proof

Suppose the space is uncountable. By the descending chain condition on
closed sets, there is a minimal uncountable closed set $F$. Choose
$x\in F$ and write $\{x\}=\bigcap_n U_n$ with each $U_n$ open. Each
$F\setminus U_n$ is a proper closed subset of $F$ and hence countable.
Their union is $F\setminus\{x\}$, contradicting uncountability.
$\blacksquare$
