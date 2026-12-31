---
name: 'First countability from countable fan tightness on hereditarily paracompact weakly first countable spaces with $G_\delta$ points'
kind: implication
hypotheses: [weakly-first-countable, hereditarily-paracompact, gdelta-points, countable-fan-tightness]
conclusion: first-countable
status: lean
lean: TopologyByExample.RadialMore.Weak.of_paracompact_gdelta
lean_proof: >-
  (@TopologyByExample.RadialMore.Weak.of_paracompact_gdelta X t h1 h2 h3).1 h4
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md)
and [hereditarily paracompact](../properties/hereditarily-paracompact.md)
and has [$G_\delta$ points](../properties/gdelta-points.md). If $X$
has [countable fan tightness](../properties/countable-fan-tightness.md),
then $X$ is [first countable](../properties/first-countable.md).

## Proof

Fix $x\in X$. Take [closed neighbourhoods with countable intersection](hereditarily-paracompact-gdelta-closed-intersection.md)
$V_n$ at $x$. With $C=X$ in the [fan tightness argument](weak-base-fan-trace.md),
the countability condition holds because $\bigcap_n\overline{V_n}$
is already countable. We obtain a countable local base at $x$. $\blacksquare$
