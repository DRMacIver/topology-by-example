---
property: gdelta-space
value: true
when: [hereditarily-lindelof, gdelta, countable-closures]
status: lean
lean: TopologyByExample.CountableDeletion.gdeltaSpace
---
By the [description of open sets](../results/open-difference.md), every
closed subset $A$ of $X'$ has the form $F\cup C$, where $F$ is closed
in $X$ and $C$ is countable. The set $K=F\cup\overline C$, with closure
taken in $X$, is closed in $X$ and hence a $G_\delta$ there. It is also
a $G_\delta$ in $X'$. By hypothesis $K\setminus A$ is countable, so it is
[closed in the refinement](countable-sets-closed.md). Thus
$A=K\cap(X'\setminus(K\setminus A))$ is a $G_\delta$ in $X'$. $\blacksquare$
