---
name: Tagged oscillating pairs
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.SplitRows.old_nonempty}
lean:
  type: TopologyByExample.SplitRows.Old
  module: TopologyByExample.Spaces.SplitExtension
references:
  - source: peng-2015-l-space-square
    locator: 'Theorem 1.1, p. 233'
    note: 'A different L-space whose square has an uncountable closed discrete subset.'
forms:
  subject: the tagged oscillating pairs
---
## Definition

Write $Y$ for the [oscillating pairs of rows](../oscillating-pairs/index.md).
The two rows $r_{\beta,0},r_{\beta,1}\in\mathbb N^{\omega_1}$ agree
in every column before $\beta$. In column $\alpha$, all rows indexed
by $\beta\le\alpha$ have distinct labels.

Keep the side as an extra coordinate. With $\{0,1\}$ discrete, let
$$
T=\{(r_{\beta,b},b):\beta<\omega_1,\ b\in\{0,1\}\}
  \subseteq Y\times\{0,1\}.
$$
Thus the two sides are clopen in $T$.

## Description

The space $T$ is [hereditarily Lindelöf](hereditarily-lindelof.md), but
[its square is not Lindelöf](lindelof-square.md). There is an
[uncountable closed discrete matching](results/matching.md) between
the two sides.

Forgetting the side gives a continuous bijection $p:T\to Y$.
Every open set $U$ of $Y$ satisfies
[$p^{-1}(\overline U)=\overline{p^{-1}(U)}$](results/closure.md).
This explains why the finer topology still fails to be
[Baire](baire.md) or [extremally disconnected](extremally-disconnected.md).
