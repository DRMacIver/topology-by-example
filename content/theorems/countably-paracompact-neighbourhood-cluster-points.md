---
name: 'The cluster points of a neighbourhood filter in a countably paracompact space form a countably compact set'
kind: general
concerns:
  properties: [countably-paracompact, countably-compact]
status: lean
lean: TopologyByExample.Alpha.countablyCompact_clusterPt
---
## Statement

Let $x$ be a point of a
[countably paracompact](../properties/countably-paracompact.md)
space $X$. The set
$$C(x)=\bigcap_{U\in\mathcal N(x)}\overline U$$
of points that cannot be separated from $x$ by disjoint neighbourhoods
is [countably compact](../properties/countably-compact.md).

## Proof

Otherwise there are decreasing nonempty relatively closed sets
$F_n\subseteq C(x)$ with empty intersection. These sets are closed
in $X$, since $C(x)$ is closed. Take
[open expansions](countably-paracompact-decreasing-closed-sets.md)
$G_n\supseteq F_n$ with $\bigcap_n\overline{G_n}=\varnothing$.

Every $G_n$ contains a point of $C(x)$ and therefore meets every
neighbourhood of $x$. This puts $x$ in all of the closures, a
contradiction. $\blacksquare$
