---
name: Every point is a cut point
status: lean
lean: TopologyByExample.OscillatoryGraph.not_isPreconnected_compl_singleton
order: 4
---
## Statement

For every $p\in G$, the complement $G\setminus\{p\}$ is disconnected.

## Proof

Write $p=(t,g(t))$. The two nonempty subsets
$$\{(x,g(x)):x<t\},\qquad \{(x,g(x)):x>t\}$$
are disjoint and relatively open in $G\setminus\{p\}$. Since the graph has exactly
one point above $t$, these sets cover the complement. $\blacksquare$
