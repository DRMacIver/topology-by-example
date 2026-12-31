---
name: 'Countable intersections of closed neighbourhoods in hereditarily paracompact spaces'
kind: general
concerns:
  properties: [hereditarily-paracompact, gdelta-points]
status: lean
lean: TopologyByExample.HereditarilyParacompactSpace.countable_intersection
---
## Statement

In a [hereditarily paracompact](../properties/hereditarily-paracompact.md)
space with [$G_\delta$ points](../properties/gdelta-points.md), each
point has a countable family of closed neighbourhoods with countable
intersection.

## Proof

Write $\{x\}=\bigcap_n U_n$ with each $U_n$ open. By
[shrinking up to a Noetherian subspace](hereditarily-paracompact-shrinking.md),
choose open neighbourhoods $V_n$ of $x$ for which
$\overline{V_n}\setminus U_n$ is Noetherian. These remainders inherit
the $G_\delta$ property of points and are therefore
[countable](noetherian-gdelta-points-countable.md).
The closed neighbourhoods $\overline{V_n}$ work since
$$\bigcap_n\overline{V_n}\subseteq
\{x\}\cup\bigcup_n(\overline{V_n}\setminus U_n).$$ $\blacksquare$
