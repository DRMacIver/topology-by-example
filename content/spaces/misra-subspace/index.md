---
name: Misra’s Urysohn subspace
aliases: []
cross_ids:
  pi-base: S000178
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
lean:
  type: TopologyByExample.MisraSubspace
  module: TopologyByExample.Spaces.General.Bundle19
references:
- source: misra-1972
  locator: Example 3.1, p. 352
---
## Definition

In [Misra’s $E_0$](../misra-e0/index.md), let
$$M = \{a\} \cup \{c_\alpha : \alpha < \omega_1\} \cup \{a_{\alpha\beta} : \alpha, \beta < \omega_1\}$$
be the subset obtained by deleting the apex $b$ and all $b$-sheet cells $b_{\alpha\beta}$, and give $M$ the subspace topology. The complement $E_0 \setminus M = \{b\} \cup \{b_{\alpha\beta} : \alpha, \beta < \omega_1\}$ is open in $E_0$, so $M$ is a closed subspace of $E_0$.

For each $\alpha < \omega_1$, write $R_\alpha^M = M \cap R_\alpha = \{c_\alpha\} \cup \{a_{\alpha\beta} : \beta < \omega_1\}$ for the $\alpha$-th row in $M$, which is open in $M$. Every single-sheet neighbourhood $A(\delta) = \{a\} \cup \{a_{\alpha\beta} : \delta < \alpha < \omega_1,\ \beta < \omega_1\}$ lies in $M$ and is open in $M$.

## Description

The space is [totally separated](totally-separated.md) but [not semiregular](semiregular.md). It is a [P-space](p-space.md) of [cardinality $\aleph_1$](results/cardinality.md), [scattered](scattered.md) and [metacompact](metacompact.md), but [not countably paracompact](countably-paracompact.md), [not pseudocompact](pseudocompact.md), [not extremally disconnected](extremally-disconnected.md) and does [not satisfy the countable chain condition](countable-chain-condition.md).
