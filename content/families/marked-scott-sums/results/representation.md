---
name: Representing all allowed supports
when: [admissible]
status: lean
lean: TopologyByExample.MarkedScottSum.IsMarking.covers
order: 10
---
## Statement

If $A$ admits simultaneous local constancy, each $S\in P_A$ is
represented by a [valid parameter](valid.md) at some finite depth.

## Proof

Write $S=L_n(x)$. For each unmarked leaf choose $d_i=f_{n,i}(x)$.
For a marked leaf $a=f_{n,i}(x)$ choose a length $l$ isolating $a$
in $S$. Take $d_i$ to be [an unmarked branch in $[a]_l$](outside.md).
Any cylinder about $a$ missing $d_i$ is contained in $[a]_l$ and hence
also isolates $a$. $\blacksquare$
