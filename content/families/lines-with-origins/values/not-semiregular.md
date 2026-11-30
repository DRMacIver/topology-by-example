---
property: semiregular
value: false
when: [nontrivial]
status: lean
lean: TopologyByExample.LineWithOrigins.not_semiregularSpace
---
Choose $i \ne j$ in $I$. The set $U$ of points other than the origins $0_k$, $k \ne i$, is
open: $\varphi_k^{-1}(U)$ is the real line for $k = i$ and the real line without $0$ otherwise.
It contains $0_i$ but not $0_j$. Every regular open set containing $0_i$
[contains every origin](../results/regular-open-sets-contain-every-origin.md), in particular
$0_j$, so it does not lie in $U$. Hence the regular open sets do not form a base. $\blacksquare$
