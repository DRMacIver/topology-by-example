---
name: Functionally Hausdorff spaces are Urysohn
kind: implication
hypotheses: [functionally-hausdorff]
conclusion: urysohn
status: lean
lean: TopologyByExample.t25Space_of_functionallyHausdorffSpace
cross_ids:
  pi-base: [T000086]
---
## Statement

Every [functionally Hausdorff](../properties/functionally-hausdorff.md) space is
[Urysohn](../properties/urysohn.md).

## Proof

Let $X$ be functionally Hausdorff and $x \ne y$, and let $f : X \to [0, 1]$ be
continuous with $f(x) = 0$ and $f(y) = 1$. The sets
$U = f^{-1}([0, 1/3))$ and $V = f^{-1}((2/3, 1])$ are open neighbourhoods of $x$
and $y$. The sets $f^{-1}([0, 1/3])$ and $f^{-1}([2/3, 1])$ are closed and contain
$U$ and $V$, so they contain $\overline{U}$ and $\overline{V}$; they are disjoint,
so $\overline{U} \cap \overline{V} = \emptyset$. $\blacksquare$
