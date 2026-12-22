---
name: Countable intersections of neighbourhoods
order: 5
status: lean
lean: TopologyByExample.LadderTreeCopies.countableInterFilter_into
---
## Statement

For every $z\in Z$ the intersection of countably many neighbourhoods of $z$ in $K$ is a neighbourhood of $z$.

## Proof

The set $Y$ is open in $K$. An infinite sequence is isolated. Let $z=t$ be a node and let the neighbourhoods contain
$V(t,\beta_i)$ for $i\in\mathbb N$. There is a countable ordinal $\beta$ with $\beta_i\le\beta$ for all $i$. Then
$V(t,\beta)$ is contained in all the neighbourhoods. $\blacksquare$
