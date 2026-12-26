---
name: A submetrizable space without a closed discrete set of size continuum has a separable metrizable compression
kind: implication
hypotheses: [submetrizable, ~closed-discrete-continuum]
conclusion: separable-compression
status: lean
lean: TopologyByExample.SeparableCompression.of_no_closed_discrete_continuum
---
## Statement

Every [submetrizable](../properties/submetrizable.md) space without a
[closed discrete subset of size $\mathfrak c$](../properties/closed-discrete-continuum.md)
has a [separable metrizable compression](../properties/separable-compression.md).

## Proof

Fix a coarser metric topology. Every closed discrete set in this
topology is also closed and discrete in the original topology.

For each positive integer $n$, take a locally finite open refinement
of the cover by metric balls of radius $1/n$, and choose a point from
each nonempty member. Every point has a neighbourhood meeting the set
$D_n$ of chosen points in only finitely many points. Deleting those
other than the point itself shows that $D_n$ is closed and discrete.
Thus $|D_n|<\mathfrak c$.

Every point is within $2/n$ of some point of $D_n$, so the union of
the $D_n$ is dense in the metric topology and has cardinality at most
$\mathfrak c$. The metric space therefore has a
[separable metrizable compression](submetrizable-density-at-most-c-implies-separable-compression.md).
This topology is also coarser than the original one. $\blacksquare$
