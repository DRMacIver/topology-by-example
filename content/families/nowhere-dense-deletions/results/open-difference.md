---
name: 'One deletion per open set'
order: 4
status: lean
lean: TopologyByExample.ThinDeletion.difference
when: [hereditarily-lindelof]
---
## Statement

When $X$ is hereditarily Lindelöf, every open subset of $X_\kappa$
is itself of the form $U\setminus N$ with $U$ open in $X$ and
$N$ an allowed deletion.

## Proof

Write the set $A$ as a union of basic opens $V_i\setminus N_i$.
Put $U=\bigcup_i V_i$. Each $V_i$ lies in the closure of the
original interior of $A$, because $V_i\setminus\overline{N_i}$
is dense in $V_i$ and open in $X$. Hence $U\setminus A$ lies in
the boundary of that interior and is nowhere dense in $X$.

By hereditary Lindelöfness countably many $V_i$ cover $U$.
Their deletions cover $U\setminus A$, which therefore has size
at most $\lambda$. Take $N=U\setminus A$. $\blacksquare$
