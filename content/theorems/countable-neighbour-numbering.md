---
name: 'Numbering the neighbours in a graph of countable degree'
kind: general
status: lean
lean: TopologyByExample.IncidentTwins.component_numbering
---
## Statement

Let $R$ be a symmetric relation on a set $A$ such that
$R[a]=\{b:aRb\}$ is countable for each $a$. There is a map
$j:A\to\mathbb N$ injective on $R[a]$ for every $a$.

## Proof

Starting from a point, take all its neighbours, all their
neighbours, and so on. Each step adds at most countably many
points. Thus each component, the set reachable from a point by
finitely many steps, is countable. Choose an injection into
$\mathbb N$ on each component. Since the components partition
$A$, the injections combine into the required map. $\blacksquare$
