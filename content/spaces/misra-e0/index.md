---
name: Misra’s $E_0$
aliases: []
cross_ids:
  pi-base: S000177
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
lean:
  type: TopologyByExample.MisraE0
  module: TopologyByExample.Spaces.General.Bundle19
references:
- source: misra-1972
  locator: Example 3.1, p. 352
---
## Definition

Let $E_0$ be the set consisting of two *apices* $a$ and $b$, a *row point* $c_\alpha$ for each countable ordinal $\alpha < \omega_1$, and *cells* $a_{\alpha\beta}$ (the *$a$-sheet*) and $b_{\alpha\beta}$ (the *$b$-sheet*) for all $\alpha, \beta < \omega_1$. A subset $U \subseteq E_0$ is open if it satisfies the following conditions:

- whenever $c_\alpha \in U$, the set $U$ contains all but countably many cells $a_{\alpha\beta}$ and all but countably many cells $b_{\alpha\beta}$ ($\beta < \omega_1$);
- whenever $a \in U$, there is $\delta < \omega_1$ such that for every $\alpha > \delta$, the set $U$ contains all but countably many cells $a_{\alpha\beta}$ ($\beta < \omega_1$), where the countable set of omitted indices $\beta$ may depend on $\alpha$;
- whenever $b \in U$, there is $\delta < \omega_1$ such that for every $\alpha > \delta$, the set $U$ contains all but countably many cells $b_{\alpha\beta}$ ($\beta < \omega_1$), where the countable set of omitted indices $\beta$ may depend on $\alpha$.

These sets form a topology: the empty set and $E_0$ satisfy the conditions; arbitrary unions preserve the cocountable conditions, inheriting the threshold $\delta$ from any member containing $a$ or $b$; and finite intersections preserve them because a union of two countable sets is countable and any two thresholds $\delta_1, \delta_2 < \omega_1$ have a common bound $\max(\delta_1, \delta_2) < \omega_1$. Every cell $a_{\alpha\beta}$ and $b_{\alpha\beta}$ is isolated.

For each $\alpha < \omega_1$, write
$$R_\alpha = \{c_\alpha\} \cup \{a_{\alpha\beta}, b_{\alpha\beta} : \beta < \omega_1\}$$
for the *$\alpha$-th row*, which is open. For each $\delta < \omega_1$, write
$$A(\delta) = \{a\} \cup \{a_{\alpha\beta} : \delta < \alpha < \omega_1,\ \beta < \omega_1\}, \qquad B(\delta) = \{b\} \cup \{b_{\alpha\beta} : \delta < \alpha < \omega_1,\ \beta < \omega_1\}$$
for the *single-sheet apex neighbourhoods* above $\delta$, both of which are open.

## Description

The space is [Hausdorff](t2.md) and [semiregular](semiregular.md), but [not Urysohn](urysohn.md). It is a [P-space](p-space.md) (countable intersections of open sets are open) of [cardinality $\aleph_1$](results/cardinality.md). It is [scattered](scattered.md) and [metacompact](metacompact.md), but [not countably paracompact](countably-paracompact.md), [not pseudocompact](pseudocompact.md) and does [not satisfy the countable chain condition](countable-chain-condition.md).

Its closed subspace obtained by deleting $b$ and the $b$-sheet, [Misra’s Urysohn subspace](../misra-subspace/index.md), is [totally separated](../misra-subspace/totally-separated.md) but [not semiregular](../misra-subspace/semiregular.md).
