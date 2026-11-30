---
name: Neighbourhoods of the two origins meet
order: 1
status: lean
lean: TopologyByExample.CircleTwoOrigins.inter_nonempty_of_mem_nhds
---
## Statement

Every neighbourhood of $a$ meets every neighbourhood of $b$.

## Proof

A neighbourhood of $a$ contains $\{a\} \cup \{e^{it} : 0 < |t| < \varepsilon\}$ and a neighbourhood
of $b$ contains $\{b\} \cup \{e^{it} : 0 < |t| < \delta\}$, for some $\varepsilon, \delta > 0$. Both
contain the point $e^{it}$ with $t = \min(\varepsilon, \delta)/2$. $\blacksquare$
