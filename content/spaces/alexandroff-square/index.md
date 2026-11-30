---
name: "Alexandroff square"
aliases: []
cross_ids:
  steen-seebach: [101]
  pi-base: S000099
construction: base
lean:
  type: "TopologyByExample.AlexandroffSquare"
  module: TopologyByExample.Spaces.AlexandroffSquare
---
## Definition

The *Alexandroff square* $X$ is the unit square $[0, 1] \times [0, 1]$ with the topology generated
by the following sets:

- the horizontal strips $[0, 1] \times U$, for $U$ open in $[0, 1]$;
- the complements of the vertical lines $\{x\} \times [0, 1]$;
- the vertical lines with their diagonal point removed, $(\{x\} \times [0, 1]) \setminus \{(x, x)\}$.

Write $\Delta = \{(t, t) : t \in [0, 1]\}$ for the diagonal. A finite intersection of generating
sets containing a point $(x, y)$ off the diagonal contains a vertical segment
$\{x\} \times (y - \varepsilon, y + \varepsilon)$ with $(x, x)$ removed, which is itself such an
intersection; one containing a point $(s, s)$ of $\Delta$ uses no punctured vertical line, so it is
a horizontal strip around height $s$ with finitely many vertical lines $\{x\} \times [0, 1]$,
$x \ne s$, removed.

## Description

The space is [Hausdorff](t2.md), [compact](compact.md) and [sequentially compact](sequentially-compact.md).
The [vertical lines and the diagonal are arcs](results/arcs.md), so it is
[path connected](path-connected.md). Along each horizontal line, the points
[converge to the diagonal point of the line](results/horizontal-convergence.md); so the space is
[not first countable](first-countable.md). It is [not locally connected](locally-connected.md),
does [not satisfy the countable chain condition](countable-chain-condition.md), since the punctured
vertical lines are uncountably many disjoint open sets, and is
[not completely normal](completely-normal.md).
