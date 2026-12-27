---
name: 'A common array for the two admission rules'
order: 10
status: lean
lean: TopologyByExample.IdealPoint.Ranked.Tree.Panel.comparison
---
## Statement

The [array points](projection-hits.md) $t_{\alpha,n}$ belong
to both $X_0$ and $X_1$. There is a continuous map $X_0\to X_1$
fixing all of them.

## Proof

Call a label a cell if its children form a finite initial segment
of the [marks](../../ideal-point-spaces/results/marks.md).
Admission of a cell is the same under both rules, since all marks
are admitted and a finite support is always sparse.

The two rules also agree on labels whose children are all cells.
In an admitted support only finitely many children have any
particular child set. Indeed, in each sparse piece containing
such a child, the test at that child gives the bound. Now take
any test label admitted by either rule. It omits a mark, since
all the marks have the same child set. Only finitely many cells
in the given support can also omit that mark. Their initial
segments have bounded length and each occurs only finitely often.
This proves sparsity at every required test.

Retain just the coordinates whose labels have only cells as
children, setting the rest to zero. This continuous map sends
$X_0$ into $X_1$. For a retained support consider a test label
admitted by the second rule below the root rank. If its children
are cells, the first rule already tested it. Otherwise an extra
child distinguishes the test from every retained coordinate.

The tags and grid nodes of the array are retained coordinates.
To check the first rule for the array points, use the same
comparison of test labels. At labels admitted by both rules
the [finite descent argument](../../ideal-point-spaces/results/rows.md)
proves sparsity of the grid nodes, and the tags add only finitely
many children. $\blacksquare$
