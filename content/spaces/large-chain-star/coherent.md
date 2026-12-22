---
value: true
status: lean
lean: TopologyByExample.OrdinalChainStar.coherent
---
## Proof

The saturated sets are the upper sets. Write ${\uparrow}x=\{y:x\le y\}$ for the least neighbourhood of $x$. It is compact, since a member of an open cover that contains $x$ contains ${\uparrow}x$. A compact upper set $K$ is covered by the sets ${\uparrow}x$ with $x\in K$, so it is a finite union of them. It is therefore enough to see that each intersection ${\uparrow}x\cap {\uparrow}y$ is compact. If $x\le y$ or $y\le x$, it is ${\uparrow}y$ or ${\uparrow}x$. Otherwise it is contained in $\{r\}$, because any two points below a point $(\alpha,\beta)$ are comparable. $\blacksquare$
