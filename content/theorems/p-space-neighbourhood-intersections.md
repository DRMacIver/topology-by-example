---
name: P-spaces and countable intersections of neighbourhoods
kind: general
status: lean
lean: TopologyByExample.pSpace_iff_countableInterFilter_nhds
concerns:
  properties:
  - p-space
---
## Statement

A space $X$ is a [P-space](../properties/p-space.md) if and only if for every $x \in X$, every countable intersection of neighbourhoods of $x$ is again a neighbourhood of $x$.

## Proof

*If $X$ is a P-space.* Let $x \in X$ and let $\{N_i : i \in C\}$ be a countable family of neighbourhoods of $x$. For each $i \in C$, choose an open set $U_i$ with $x \in U_i \subseteq N_i$. By the P-space property, $\bigcap_{i \in C} U_i$ is open (equal to $X$ if $C = \emptyset$), contains $x$, and lies in $\bigcap_{i \in C} N_i$, so $\bigcap_{i \in C} N_i$ is a neighbourhood of $x$.

*If countable intersections of neighbourhoods are neighbourhoods.* Let $\{U_i : i \in C\}$ be a countable family of open subsets of $X$, and set $G = \bigcap_{i \in C} U_i$. For each $x \in G$, every $U_i$ is a neighbourhood of $x$, so by hypothesis $G$ is a neighbourhood of $x$. Hence $G$ is open, and $X$ is a P-space. $\blacksquare$
