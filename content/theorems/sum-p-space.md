---
name: Disjoint sums of two P-spaces are P-spaces
kind: transfer
status: lean
lean: TopologyByExample.PSpace.sum
references:
- source: misra-1972
  locator: Proposition 2.2
operator: sum
rule: all-implies
property: p-space
---
## Statement

If $X$ and $Y$ are [P-spaces](../properties/p-space.md), then their disjoint sum $X \sqcup Y$ is a P-space.

## Proof

Let $\mathcal{U}$ be a countable family of open subsets of $X \sqcup Y$. Intersecting $\bigcap \mathcal{U}$ with $X$ gives $\bigcap_{U \in \mathcal{U}} (U \cap X)$, which is a countable intersection of open subsets of $X$ and is therefore open in $X$ because $X$ is a P-space. The same holds for $Y$. Since a subset of $X \sqcup Y$ is open if and only if its intersections with $X$ and $Y$ are open in $X$ and $Y$, $\bigcap \mathcal{U}$ is open in $X \sqcup Y$. $\blacksquare$
