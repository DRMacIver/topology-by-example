---
value: true
status: lean
lean: TopologyByExample.LiphamAmalgam.AmalgamSorgenfrey.hasCountableDispersionSet
---
## Proof

The set $D$ is countable. Let $C\subseteq X\setminus D$ be connected. If $\pi(C)$ had two points, it would [contain a point $d\in D$](../cantor-tree-metric-amalgam/biconnected.md), since any two connected subsets of $Y$ with at least two points meet in $D$; as $\pi^{-1}(d)=\{d\}$, this would give $d\in C$. So $C$ lies in one fibre of $\pi$. The fibres of $\pi$ are [totally disconnected](biconnected.md), so $C$ has at most one point. Hence $X\setminus D$ is totally disconnected. $\blacksquare$
