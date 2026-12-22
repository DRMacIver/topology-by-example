---
value: true
status: lean
lean: TopologyByExample.FiniteSubsetOrder.Upper.pathConnected
---
## Proof

If $p\le q$, the map equal to $p$ at time $0$ and to $q$ at all positive times is a path, since every open set containing $p$ contains $q$. It is therefore enough to join any two points by a chain in which neighbours are comparable. Each point $(x,a)$ is comparable with $(x,0)$. If $u$ is a left element, then $(x,0)$ and $(x+\{u\},0)$ both lie below $(x+\{u\},2)$. If $u$ is a right element, both lie below $(x+\{u\},3)$. Adding or removing the elements of a finite set one at a time joins $(x,0)$ to $(y,0)$ for all $x,y\in G$. $\blacksquare$
