---
name: "Alexandroff square"
aliases: []
cross_ids:
  steen-seebach: [101]
  pi-base: S000099
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.AlexandroffSquare"
  module: TopologyByExample.Spaces.AlexandroffSquare
---
## Definition

The **Alexandroff square** $X$ is the unit square $[0, 1] \times [0, 1]$ with the topology generated
by the following sets:

- the horizontal strips $[0, 1] \times U$, for $U$ open in $[0, 1]$;
- the complements of the vertical lines $\{x\} \times [0, 1]$, for $x \in [0, 1]$;
- the punctured vertical lines $(\{x\} \times [0, 1]) \setminus \{(x, x)\}$, for $x \in [0, 1]$.

The finite intersections of generating sets containing a point form a neighbourhood base at that
point. At a point $(x, y)$ off the diagonal ($x \ne y$), the vertical segments
$(\{x\} \times ((y - \varepsilon, y + \varepsilon) \cap [0, 1])) \setminus \{(x, x)\}$ for
$\varepsilon > 0$ form a neighbourhood base. Each such segment is the intersection of the punctured
vertical line through $x$ with a horizontal strip. Conversely, every finite intersection of
generating sets containing $(x, y)$ contains one of these segments: a strip $[0, 1] \times U$ with
$y \in U$ contains such a segment, and the only other generating sets containing $(x, y)$ — namely
the complements of vertical lines through $x' \ne x$ and the punctured vertical line through $x$ —
contain all of $(\{x\} \times [0, 1]) \setminus \{(x, x)\}$.

A point $(s, s)$ on the diagonal lies in no punctured vertical line, so the finite intersections of
generating sets containing it are the sets $[0, 1] \times U$ with finitely many vertical lines
$\{x\} \times [0, 1]$ ($x \ne s$) removed, where $U$ is an open neighbourhood of $s$ in $[0, 1]$.

## Description

The space is [Hausdorff](t2.md), [compact](compact.md) and [sequentially compact](sequentially-compact.md).
The [vertical lines](results/arcs.md) and [the diagonal](results/diagonal-arc.md) are arcs, so it is
[injectively path connected](injectively-path-connected.md) and hence path connected, since
[injectively path connected spaces are path connected](../../theorems/injectively-path-connected-implies-path-connected.md).
Along each horizontal line, the points
[converge to the diagonal point of the line](results/horizontal-convergence.md), so the space is
[not first countable](first-countable.md). It is [not locally connected](locally-connected.md),
does [not satisfy the countable chain condition](countable-chain-condition.md), since the punctured
vertical lines are uncountably many pairwise disjoint nonempty open sets, and is
[not completely normal](completely-normal.md).
