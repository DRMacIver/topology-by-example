---
name: Closures of individual words
order: 10
status: lean
lean: TopologyByExample.Gao.closure_singleton
references:
  - {source: gao-2024, locator: Lemma 1}
---
## Statement

For every word $y \in X$, the closure of $\{y\}$ is the set $T_y$ of truncations of $y$.

## Proof

The set $T_y$ is closed (being in the closed subbase) and contains $y$, so $\overline{\{y\}} \subseteq T_y$. Conversely, every subbasic closed set containing $y$ also contains $T_y$: this holds for $T_z$ because truncation is transitive ($x \preceq y$ and $y \preceq z$ imply $x \preceq z$), and for $K_n$ because truncation does not increase length. Because finite unions and arbitrary intersections preserve the property of containing $T_y$ whenever they contain $y$, every closed set containing $y$ contains $T_y$. Therefore $\overline{\{y\}} = T_y$. $\blacksquare$
