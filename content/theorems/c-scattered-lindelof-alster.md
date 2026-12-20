---
name: Alster covers of countably metacompact Lindelöf C-scattered spaces
kind: general
concerns:
  properties: [countably-metacompact, lindelof, compact]
status: lean
lean: TopologyByExample.CScattered.alster
---
## Statement

Let $X$ be [countably metacompact](../properties/countably-metacompact.md),
[Lindelöf](../properties/lindelof.md) and $C$-scattered, meaning that
every nonempty closed set has a nonempty relatively open part with
compact closure. Then $X$ is Alster. That is, each family of
$G_\delta$ sets that covers every compact subset by finitely many
members has a countable subfamily covering $X$.

## Proof

Take all finite unions of members of the given family. These are
$G_\delta$ sets, by induction using
$$
\left(\bigcap_n U_n\right)\cup\left(\bigcap_m V_m\right)
=\bigcap_{n,m}(U_n\cup V_m).
$$
Each nonempty closed set contains a nonempty relatively open part
with compact closure and hence lying in such a finite union.
Thus [countably many of these unions cover the space](countably-metacompact-lindelof-gdelta-pieces.md).
Collecting their finitely many constituents gives a countable
subcover from the original family. $\blacksquare$
