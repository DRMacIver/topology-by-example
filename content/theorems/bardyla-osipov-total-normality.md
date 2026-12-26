---
name: 'Regular $\kappa$-bounded spaces are totally $\kappa$-normal'
kind: general
status: lean
lean: TopologyByExample.BardylaOsipov.KappaBounded.totallyKappaNormal
concerns:
  properties: [regular]
references:
  - {source: bardyla-osipov-2020, locator: "Proposition 2", note: 'For infinite $\kappa$.'}
---
## Statement

For any cardinal $\kappa$, every [regular](../properties/regular.md) [$\kappa$-bounded](bardyla-osipov-bounded.md) space $X$ is *totally $\kappa$-normal*. This means that whenever $C\subseteq X$ has cardinality at most $\kappa$, $F$ is closed in $X$ with $F\subseteq\overline C$, and $U$ is open with $F\subseteq U$, there is an open $V$ with
$$
 F\subseteq V\subseteq\overline V\subseteq U.
$$

## Proof

The set $F$ is closed in the compact space $\overline C$, so it is compact. By regularity each of its points has an open neighbourhood whose closure lies in $U$. Choose finitely many of these neighbourhoods covering $F$ and let $V$ be their union. Its closure is the union of their closures and hence lies in $U$. $\blacksquare$
