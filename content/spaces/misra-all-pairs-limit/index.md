---
name: The all-pairs Misra limit
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
lean:
  type: TopologyByExample.MisraAllPairs.Limit
  module: TopologyByExample.Spaces.MisraLimitMetacompactness
references:
- source: misra-1972
  locator: Example 5.3 and Theorem 5.4, pp. 358–360
  note: The construction here attaches along every pair of old points, replacing the
    printed successor/enumeration pattern.
---
## Definition

Let $X_0 = E_0$ be [Misra’s $E_0$](../misra-e0/index.md), with apices $a$ and $b$, row points $c_\alpha$, cells $a_{\alpha\beta}$ and $b_{\alpha\beta}$, rows $R_\alpha$, and single-sheet apex neighbourhoods $A(\delta)$ and $B(\delta)$.

Define spaces $X_n$ inductively for $n \in \mathbb{N}$ as follows. Given $X_n$, form the disjoint union of $X_n$ with one copy of $E_0$ for each ordered pair $(x, y) \in X_n^2$, including diagonal pairs $(x, x)$. In the copy indexed by $(x, y)$, identify the apex $a$ with $x$ and the apex $b$ with $y$, and give the resulting quotient $X_{n+1}$ the quotient topology. Write $i_n : X_n \to X_{n+1}$ for the canonical *bonding map*.

The **all-pairs Misra limit** $X_\omega$ is the quotient of $\bigsqcup_{n \in \mathbb{N}} X_n$ that identifies each point $x \in X_n$ with $i_n(x) \in X_{n+1}$, endowed with the quotient topology. Write $j_n : X_n \to X_\omega$ for the canonical map from stage $n$.

## Description

The space is a [connected](connected.md), [Hausdorff](t2.md) [P-space](p-space.md) of [cardinality $\aleph_1$](results/cardinality.md). It is [semiregular](semiregular.md) and [metacompact](metacompact.md), but [not Urysohn](urysohn.md), [not biconnected](biconnected.md), [not locally connected](locally-connected.md), [not countably paracompact](countably-paracompact.md) and does [not satisfy the countable chain condition](countable-chain-condition.md). The images of its finite stages are [closed](results/closed-stages.md) and [nowhere dense](results/nowhere-dense-stages.md), so $X_\omega$ is [meagre](second-category.md).

Attaching a copy of $E_0$ along every ordered pair of points at each stage ensures connectedness. By contrast, the [sparse Misra limit](../misra-sparse-limit/index.md) attaches copies only along prescribed successor and limit-enumeration pairs in each strand, and [is not connected](../../theorems/misra-sparse-limit-disconnected.md).
