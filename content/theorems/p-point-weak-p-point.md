---
name: P-points are weak P-points
kind: general
status: lean
lean: TopologyByExample.SpecialPoints.IsPPoint.isWeakPPoint
concerns:
  properties: [t1]
  spaces: [stone-cech-remainder]
---
## Statement

In a topological space $X$, a point $p \in X$ is a *P-point* if every countable intersection of neighbourhoods of $p$ is a neighbourhood of $p$, and a *weak P-point* if $p \notin \overline{A}$ whenever $A \subseteq X \setminus \{p\}$ is countable. In a [T₁](../properties/t1.md) space, every P-point is a weak P-point.

## Proof

Let $p$ be a P-point in a T₁ space $X$, and let $A \subseteq X \setminus \{p\}$ be countable. For each $a \in A$, the complement $X \setminus \{a\}$ is open because $X$ is T₁ and contains $p$ because $a \ne p$, so it is a neighbourhood of $p$. Because $p$ is a P-point and $A$ is countable, the intersection $X \setminus A = \bigcap_{a \in A} (X \setminus \{a\})$ is a neighbourhood of $p$ (if $A = \emptyset$, this intersection is $X$). Since $X \setminus A$ is disjoint from $A$, it follows that $p \notin \overline{A}$. $\blacksquare$
