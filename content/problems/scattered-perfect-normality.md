---
name: Clopen separation in perfectly normal scattered spaces
origin: here
status: solved-here
settled_by: Collapsing one or two closed fibres in the scattered rank space gives both examples in ZFC.
lean:
  - declaration: TopologyByExample.Scatter.Single.not_zeroDimensionalSpace
    statement: The quotient collapsing one fibre has no clopen base.
  - declaration: TopologyByExample.Scatter.Double.not_totallySeparatedSpace
    statement: The quotient collapsing both fibres separately is not totally separated.
literature_search: "We found conditional constructions in the literature on scattered spaces and strong zero-dimensionality, but no ZFC decision of these existence questions."
axioms: [ch]
properties: [perfectly-normal, scattered, zero-dimensional, totally-separated]
combinations:
  - [perfectly-normal, scattered, ~zero-dimensional]
  - [perfectly-normal, scattered, ~totally-separated]
notes:
  - notes/sat-sampling/main-68/coverage/scattered.md
---
## Statement

Can one exhibit in ZFC a [perfectly normal](../properties/perfectly-normal.md)
[scattered](../properties/scattered.md) space without a
[clopen base](../properties/zero-dimensional.md)? Can one exhibit such a
space in which two distinct points have no
[clopen separator](../properties/totally-separated.md)?

## Solution

Both examples exist in ZFC. In the scattered rank space two disjoint
[closed fibres have no clopen separator](../spaces/scattered-rank-single-quotient/results/inseparable-fibres.md).
Collapsing [one fibre](../spaces/scattered-rank-single-quotient/index.md)
gives the first example. Collapsing [both separately](../spaces/scattered-rank-double-quotient/index.md)
gives the second.

The two existence questions are equivalent. A scattered space is $T_0$,
since every two-point subspace has an isolated point. Thus a clopen base
would distinguish any two points. Here the space is even $T_1$. If $y$
lies in the closure of $\{x\}$, every open set containing $y$ contains
$x$. Since the closure of $\{y\}$ is a $G_\delta$, it contains $x$, so
the two points have the same closure and coincide.

Conversely, suppose $x$ has an open neighbourhood $U$ containing no
clopen neighbourhood of $x$. Collapse the nonempty closed set
$X\setminus U$ to one point. In the quotient no clopen set separates
that point from the image of $x$, since its inverse image would give a
clopen neighbourhood as above. The quotient is still scattered. Any
subset meeting the open copy of $U$ has an isolated point there, and
only one point lies outside this copy.

To see perfect normality, pull disjoint closed sets back to $X$. If
neither inverse image meets the collapsed set, add it to the second
before separating them by open sets, then remove it from the second
open set. Otherwise one inverse image already contains it. Either way
the resulting open sets are saturated, so give disjoint open sets in
the quotient. Likewise, the inverse image of a closed set is a countable
intersection of open sets. If it misses the collapsed set, remove that
set from every term. All terms are now saturated, so their images give
the required countable intersection downstairs.

Under the [continuum hypothesis](../axioms/ch.md), collapsing
[one line](../spaces/scattered-plane-line-quotient/zero-dimensional.md)
in a scattered refinement of the plane gives the first example. Collapsing
[two lines separately](../spaces/scattered-plane-two-line-quotient/totally-separated.md)
gives the second.
