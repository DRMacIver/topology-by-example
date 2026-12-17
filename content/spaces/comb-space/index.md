---
name: Comb space
aliases: [the comb]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CombSpace
  module: TopologyByExample.Spaces.SparseTwin001
references:
  - {source: willard, locator: "27.8(b)", note: "a similar subset of the plane, made of horizontal segments accumulating at a segment, that is path connected but not locally connected"}
forms:
  subject: the comb space
---
## Definition

Let $T = \{0\} \cup \{1/n : n = 1, 2, 3, \dots\}$. The **comb space** is the subset
$$C = \bigl([0, 1] \times \{0\}\bigr) \cup \bigl(T \times [0, 1]\bigr)$$
of the plane, with the subspace topology. The segment $[0, 1] \times \{0\}$ is the
*base*, and the vertical segments $\{t\} \times [0, 1]$, $t \in T$, are the
*teeth*. The teeth $\{1/n\} \times [0, 1]$ accumulate at the tooth
$\{0\} \times [0, 1]$.

## Description

The comb is a [compact](compact.md) [metrizable](metrizable.md) space. So it is
perfectly normal, since
[metrizable spaces are perfectly normal](../../theorems/metrizable-implies-perfectly-normal.md),
and, being compact and hence Lindelöf, second countable, since
[Lindelöf metrizable spaces are separable](../../theorems/lindelof-metrizable-implies-separable.md)
and [separable metrizable spaces are second countable](../../theorems/separable-metrizable-implies-second-countable.md).
It is
[injectively path connected](injectively-path-connected.md) (and hence path connected): every point is joined to the origin by going
down its tooth and along the base. But it is
[not locally connected](locally-connected.md), at the point $(0, 1)$ for example,
since
[a connected set above the base lies in a single tooth](results/connected-sets-in-one-tooth.md).
So path connectedness does not imply local connectedness, even for compact
metrizable spaces. The comb is also
[contractible](results/contractible.md).

Removing from the comb the points $(0, y)$ with $0 < y < 1$ leaves the *deleted
comb* $D = C \setminus \{(0, y) : 0 < y < 1\}$, in which the point $(0, 1)$ and
the origin remain. It is [connected](results/deleted-comb-connected.md) but
[not path connected](results/deleted-comb-not-path-connected.md).
