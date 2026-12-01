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

Start with $X_0=E_0$, [Misra’s two-sheet space](../misra-e0/index.md). Given $X_n$, take its disjoint union with one copy of $E_0$ for every ordered pair $(x,y)\in X_n^2$. Identify the first apex of that copy with $x$ and its second apex with $y$, and give the resulting space $X_{n+1}$ the quotient topology. Diagonal pairs are included.

The **all-pairs Misra limit** is the quotient of $\bigsqcup_{n\in\mathbb N}X_n$ that identifies each point with its image in the next stage. It carries the quotient topology.

## Description

This is a [connected](connected.md), [Hausdorff](t2.md) [P-space](p-space.md) of [cardinality $\aleph_1$](results/cardinality.md). It is [semiregular](semiregular.md) and [metacompact](metacompact.md), but [not Urysohn](urysohn.md), [not locally connected](locally-connected.md) and [not countably paracompact](countably-paracompact.md). Its [closed nowhere dense finite stages](results/nowhere-dense-stages.md) form a countable cover.

Each attachment uses every ordered pair of old points. This differs from the successor and limit-enumeration pairs in the printed construction of $E_\omega$. That [sparse attachment pattern admits a nonconstant continuous Boolean-valued function on its limit](../../theorems/misra-sparse-limit-disconnected.md), whereas the all-pairs construction here is connected.
