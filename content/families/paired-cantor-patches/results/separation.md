---
name: 'Disjointizing a countable clopen cover'
order: 21
status: lean
lean: TopologyByExample.TwinPatches.System.Refinement.ultranormal
---
## Statement

If every countable open cover of $X$ has a countable clopen
refinement then $X$ is ultranormal.

## Proof

Given disjoint closed sets $A,B$, refine their two complements
by a countable clopen cover. Enumerate it and subtract from each
member the union of the finitely many earlier members.
The resulting clopen sets partition $X$. Take the union of those
pieces whose original member misses $B$. This set is open, as is
its complement, and every point of $A$ lies in it. $\blacksquare$
