---
name: 'The Wallman extension $W_\kappa(H)$ is $\kappa$-bounded'
kind: general
status: lean
lean: TopologyByExample.BardylaOsipov.Wallman.kappaBounded
concerns:
  properties: [omega-bounded]
references:
  - {source: bardyla-osipov-2020, locator: "Proposition 1", note: "For spaces with closed singletons."}
---
## Statement

For every space $H$ and every infinite cardinal $\kappa$, the [Wallman extension](bardyla-osipov-wallman-pieces.md) $W_\kappa(H)$ is [$\kappa$-bounded](bardyla-osipov-bounded.md).

## Proof

Let $A\subseteq W_\kappa(H)$ have cardinality at most $\kappa$. For each $p\in A$ choose $C_p\subseteq H$ with $|C_p|\le\kappa$ and $\overline{C_p}\in p$. Then $C=\bigcup_{p\in A}C_p$ has cardinality at most $\kappa$, since $\kappa$ is infinite. For every $p\in A$, the closed superset $\overline C$ of $\overline{C_p}$ also belongs to $p$. Thus $A$ is contained in the [closed compact set](bardyla-osipov-wallman-pieces.md) $[\overline C]$. Its closure is a closed subset of that compact set and is compact. $\blacksquare$
