---
property: alpha-1
value: true
status: lean
lean: TopologyByExample.LeftDeletion.Line.alpha_one
lean_proof: 'TopologyByExample.LeftDeletion.Line.alpha_one I'
---
Let $S_n$ be countably infinite sets converging to $x$.
For each $n$, the set $S_n\cup\{x\}$ is compact, since an open set
containing $x$ leaves at most finitely many of its points uncovered.
The [left gap at $x$](../results/compact.md) and ordinary convergence
then put all but finitely many points of $S_n$ in $[x,x+1/(n+1))$.

Take the union of these truncated sets. Every neighbourhood of $x$
[contains a right interval](../results/neighbourhoods.md), hence
contains all the truncated sets from some index on. The remaining
finitely many sets each have only finitely many points outside it. $\blacksquare$
