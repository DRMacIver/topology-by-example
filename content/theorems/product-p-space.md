---
name: Products of two P-spaces are P-spaces
kind: transfer
status: lean
lean: TopologyByExample.PSpace.prod
references:
- source: misra-1972
  locator: Proposition 2.2
operator: product
rule: all-implies
property: p-space
---
## Statement

If $X$ and $Y$ are [P-spaces](../properties/p-space.md), then $X \times Y$ is a
P-space.

## Proof

Let $(x, y) \in X \times Y$ and let $\{W_i : i \in J\}$ be a countable family of
neighbourhoods of $(x, y)$ in $X \times Y$. For each $i \in J$, choose open
neighbourhoods $U_i$ of $x$ in $X$ and $V_i$ of $y$ in $Y$ with
$U_i \times V_i \subseteq W_i$. Because $X$ and $Y$ are P-spaces, the countable
intersections $\bigcap_{i \in J} U_i$ and $\bigcap_{i \in J} V_i$ are open
neighbourhoods of $x$ and $y$ by the
[neighbourhood criterion for P-spaces](p-space-neighbourhood-intersections.md).
Their product is an open neighbourhood of $(x, y)$ contained in
$\bigcap_{i \in J} W_i$, so the same criterion shows that $X \times Y$ is a
P-space. $\blacksquare$
