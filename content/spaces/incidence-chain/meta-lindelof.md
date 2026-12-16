---
value: false
status: lean
lean: TopologyByExample.IncidenceChain.not_metaLindelof
---
Let $A$ be the vertices of height zero. Cover the space by the open
sets obtained by deleting all of $A$ except at most one vertex.
These are open since $A$ is closed discrete.

Given an open refinement covering the space, choose for each $x\in A$
a member $W_x$ containing $x$. They are distinct. Inside each $W_x$
take a basic neighbourhood with depth threshold $n_x$, finite forbidden
set $F(x)$ of vertices and countable forbidden set $C_x$ of tags.

Choose an [uncountable free set](../../theorems/uncountable-free-set.md)
$S\subseteq A$ for $F$, so $F(x)\cap S=\varnothing$ for each $x\in S$.
Uncountably many vertices in $S$ have the same depth threshold $n$.
Choose a function $t$ with $t(x)\notin C_x$ for each $x\in S$.
The leaf $(0,n,S,t)$ belongs to the corresponding uncountably many
members $W_x$, so this refinement is not point-countable. $\blacksquare$
