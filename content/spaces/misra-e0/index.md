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
  module: TopologyByExample.Spaces.MisraProperties
references:
- source: misra-1972
  locator: Example 3.1, p. 352
---
## Definition

Let $E_0$ consist of two points $a,b$, row points $c_\alpha$ for $\alpha<\omega_1$, and isolated cells $a_{\alpha\beta},b_{\alpha\beta}$ for $\alpha,\beta<\omega_1$. A set $U$ is open when it satisfies the following conditions.

- If $c_\alpha\in U$, then $U$ contains all but countably many cells in each of the two sheets of row $\alpha$.
- If $a\in U$, there is $\delta<\omega_1$ such that, for every $\alpha>\delta$, the set $U$ contains all but countably many $a_{\alpha\beta}$. The countable exception set may depend on $\alpha$.
- The corresponding condition holds for $b$, using the cells $b_{\alpha\beta}$.

## Description

The space is [Hausdorff](t2.md) and [semiregular](semiregular.md), but [not Urysohn](urysohn.md). It is a [P-space](p-space.md): countable intersections of open sets remain open. It is [scattered](scattered.md) and [metacompact](metacompact.md), but [not countably paracompact](countably-paracompact.md).

Its [closed deleted-sheet subspace](../misra-subspace/index.md) is totally separated but not semiregular.
