---
name: A compact set contains only finitely many origins
status: lean
lean: TopologyByExample.LineWithOrigins.finite_setOf_origin_mem
order: 5
---
## Statement

Every compact subset of the space contains only finitely many origins.

## Proof

For $i \in I$ let $U_i$ be the set of points other than the origins $0_k$, $k \ne i$. It is open:
$\varphi_k^{-1}(U_i)$ is the real line for $k = i$ and the real line without $0$ otherwise. The
sets $U_i$ cover the space, and the only origin in $U_i$ is $0_i$. A compact set $K$ is covered
by finitely many of them, $U_{i_1}, \dots, U_{i_n}$, so the only origins in $K$ are among
$0_{i_1}, \dots, 0_{i_n}$. $\blacksquare$
