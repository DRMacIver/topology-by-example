---
value: true
status: lean
lean: TopologyByExample.LuzinBranches.compactSetsCountable
---
Let $K$ be compact in $V$. The compact set $K\setminus T_m$ is
finite, since all its points have finite open neighbourhoods.
Varying $m$ gives a countable cover of $K\setminus\{t\}$ by finite
sets. Thus compact subsets of $V$ are countable.

In $X$ each compact subset meets each of the
[countably many closed discrete pieces](../luzin-traces/sigma-closed-discrete.md)
in only finitely many points. Now any compact subset of $X\times V$
lies in the product of its countable projections.

Finally, the product is a closed subspace with its original topology,
since $\{a\}$ is open and adding $a$ to any open set in the product
gives an open set. A compact subset of the whole space therefore has
countable trace on the product and at most one other point.
$\blacksquare$
