---
name: Countably infinite discrete space
aliases: [countable discrete space, discrete topology on ℕ, the natural numbers with the discrete topology]
family: discrete-spaces
hypothesis: [countable, infinite]
hypothesis_phrase: "$X$ is countably infinite"
order: 1
witness: {X: ℕ}
example: "the natural numbers $\\mathbb{N}$"
example_name: 'the discrete space $\mathbb{N}$'
cross_ids:
  steen-seebach: [2, 135]
  pi-base: S000002
construction: base
lean:
  module: TopologyByExample.Spaces.General.Bundle01
references:
  - {source: steen-seebach-2e, locator: "Example 2", note: "the discrete topology on a countably infinite set"}
forms:
  subject: the countably infinite discrete space
---
## Definition

A countably infinite set $X$ with the discrete topology, in which every subset is
open. Any bijection of $X$ onto $\mathbb{N}$ is a homeomorphism, so every such space
is homeomorphic to $\mathbb{N}$ with the discrete topology.

A metric on a countably infinite set in which distinct points are at distance at least
$1$ induces the discrete topology: each open ball of radius $1$ is a single point, so every
point is isolated. An example is Sierpiński's metric $d(x_i, x_j) = 1 + 1/(i + j)$ for
$i \neq j$, and $d(x_i, x_i) = 0$, on a set $\{x_1, x_2, \dots\}$. It is symmetric and
vanishes only on equal points, and the triangle inequality $d(x, z) \le d(x, y) + d(y, z)$
holds: it is trivial when two of the points are equal, and otherwise
$d(x, z) < 2 < d(x, y) + d(y, z)$, since all distances between distinct points lie in
$(1, 2)$.

## Description

The space is [countable](../../families/discrete-spaces/values/countable.md), so it
is σ-compact and Lindelöf, since
[countable spaces are σ-compact](../../theorems/countable-implies-sigma-compact.md)
and [countable spaces are Lindelöf](../../theorems/countable-implies-lindelof.md).
It is [infinite](../../families/discrete-spaces/values/infinite.md), so it is not
compact, since
[compact discrete spaces are finite](../../theorems/discrete-compact-implies-finite.md),
and therefore not countably compact, since
[countably compact Lindelöf spaces are compact](../../theorems/lindelof-countably-compact-implies-compact.md).
Since [discrete spaces are metrizable](../../theorems/discrete-implies-metrizable.md),
a σ-compact, Lindelöf, metrizable space need not be countably compact.
