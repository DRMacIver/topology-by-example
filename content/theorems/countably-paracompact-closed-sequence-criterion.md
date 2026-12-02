---
name: Ishikawa's closed-sequence criterion for countable paracompactness
kind: general
status: lean
lean: TopologyByExample.countablyParacompactSpace_iff_exists_open_iInter_closure_eq_empty
concerns:
  properties: [countably-paracompact]
---
## Statement

A space $X$ is countably paracompact if and only if every decreasing sequence
$F_n$ of closed subsets with empty intersection has open supersets $G_n$
satisfying $\bigcap_n\overline{G_n}=\varnothing$.

## Proof

*If $X$ is countably paracompact*, the
[decreasing closed-set theorem](countably-paracompact-decreasing-closed-sets.md)
supplies the required open supersets.

*Conversely*, let $(U_n)$ be a countable open cover of $X$, repeating members
when necessary if the cover is finite and nonempty. Put
$F_n=X\setminus\bigcup_{i\leq n}U_i$, and choose open $G_n\supseteq F_n$
whose closures have empty intersection. Define
$$W_0=U_0,\qquad W_{n+1}=U_{n+1}\cap\bigcap_{i\leq n}G_i.$$
These sets are open and refine the cover. Each point belongs to $W_n$ for the
least $n$ such that it belongs to $U_n$, so they cover $X$.
For each point $x$, choose $m$ with $x\notin\overline{G_m}$.
The neighbourhood $X\setminus\overline{G_m}$ misses every $W_n$ with $n>m$.
The refinement is therefore locally finite. An empty cover can cover only the
empty space, where the empty refinement suffices. $\blacksquare$
