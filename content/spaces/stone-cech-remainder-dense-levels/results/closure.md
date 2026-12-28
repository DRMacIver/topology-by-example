---
name: Closures of traces on tails
status: lean
lean: TopologyByExample.RemainderLevels.mem_closure_of_trace
---
## Statement

If $U$ is open in the original topology and $U\cap T_n\subseteq W$,
then $U$ lies in the closure of $W$ in the refinement.

## Proof

Let $x\in U\cap D_m$. For every original open neighbourhood $V$
of $x$, the intersection $U\cap V$ meets $D_k$ for any
$k>\max\{m,n\}$. Thus the basic neighbourhood
$\{x\}\cup(V\cap T_m)$ meets $U\cap T_n$. $\blacksquare$
