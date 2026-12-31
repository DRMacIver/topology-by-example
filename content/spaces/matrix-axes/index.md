---
name: 'Union of the matrix axes'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
requires: [tower-number-continuum]
lean:
  type: 'TopologyByExample.Alpha.Axes.Example required_pos_tower_2d_number_2d_continuum'
  module: TopologyByExample.Theorems.AlphaProductsAxesModel
forms:
  subject: the union of the matrix axes
---
## Definition

Assume [the tower number equals the continuum](../../axioms/tower-number-continuum.md).
Then [$\mathfrak p=\mathfrak c$](../../theorems/tower-number-continuum-implies-p-eq-c.md).
Choose the [supports of increasing heights](../../theorems/alpha-4-axes-supports.md)
on $D=\mathbb N^2$ and let $o=(0,0)$.

For $b\in\mathbb N$ a test on side $b$ is a subset of $D$ meeting
each row $\{n\}\times\mathbb N$ and each support of height at least
$b$ in finitely many points. Call a set admissible on side $b$ if
it meets every test there finitely. In $X_b$ isolate the points of
$D\setminus\{o\}$ and declare a set containing $o$ open if it
contains all but finitely many points of every admissible set.

Take the [union of the axes](../../theorems/alpha-4-axes-limits.md)
in $\prod_b X_b$. Its points are the vectors differing from the
constant vector $o$ in at most one coordinate. Use the subspace
topology.

## Description

This [countable space](countable.md) has just
[one nonisolated point](almost-discrete.md). All
[finite powers](../../theorems/alpha-4-finite-powers.md), including the
[square](../matrix-axes-square/index.md), are strongly Fréchet–Urysohn.
The [countable power](../matrix-axes-power/index.md) fails $\alpha_4$
and is nonsequential.
