---
name: 'A point with large traces'
order: 14
status: lean
lean: TopologyByExample.ThinDeletion.condensation
when: [hereditarily-lindelof]
---
## Statement

Suppose $X$ is hereditarily Lindelöf. If $F\subseteq X$ has
cardinality greater than an infinite cardinal $\mu$, there is
$p\in F$ such that $|V\cap(F\setminus\{p\})|>\mu$ for every
open neighbourhood $V$ of $p$ in $X$.

## Proof

Otherwise cover $F$ by open neighbourhoods each meeting $F$ in
at most $\mu$ points, counting the centre too since $\mu$ is
infinite. A countable subcover would give $|F|\le\mu$. $\blacksquare$
