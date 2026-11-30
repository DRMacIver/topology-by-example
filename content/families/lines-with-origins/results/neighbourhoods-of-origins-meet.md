---
name: Neighbourhoods of two origins meet
status: lean
lean: TopologyByExample.LineWithOrigins.inter_nonempty_of_mem_nhds
order: 1
---
## Statement

Let $i, j \in I$. Every neighbourhood of $0_i$ meets every neighbourhood of $0_j$.

## Proof

A neighbourhood of $0_i$ contains $\{0_i\} \cup \{x : 0 < |x| < \varepsilon\}$ and a neighbourhood
of $0_j$ contains $\{0_j\} \cup \{x : 0 < |x| < \delta\}$, for some $\varepsilon, \delta > 0$. Both
contain the point $x = \min(\varepsilon, \delta)/2$. $\blacksquare$
