---
name: A discrete subspace of single-jump functions
order: 10
status: lean
lean: TopologyByExample.Helly.discrete_jumps
references:
  - {source: steen-seebach-2e, locator: 'Example 107, item 4'}
---
## Statement

Helly space contains a discrete subspace of cardinality $\mathfrak{c}$.

## Proof

For each $t \in I$, define the nondecreasing function $j_t \in H$ by
$$
j_t(x) = \begin{cases} 0 & \text{if } x < t, \\ 1/2 & \text{if } x = t, \\ 1 & \text{if } x > t. \end{cases}
$$
For each $t \in I$, the set $U_t = \{f \in H : 0 < f(t) < 1\}$ is open in $H$ and satisfies $U_t \cap \{j_s : s \in I\} = \{j_t\}$. In particular, the map $t \mapsto j_t$ is injective, so $\{j_t : t \in I\}$ is a discrete subspace of $H$ of cardinality $|I| = \mathfrak{c}$. $\blacksquare$
