---
name: The axis is closed, discrete, of cardinality continuum
status: lean
lean: TopologyByExample.HalfDisc.isClosed_discreteTopology_mk_axis
order: 3
---
## Statement

The $x$-axis $L$ is closed, the subspace topology on $L$ is discrete, and $L$ has cardinality
$\mathfrak{c}$.

## Proof

Its complement $H$ [is open](open-half-plane-euclidean.md). The open set
$\{(x, 0)\} \cup H_1(x)$ meets $L$ only in $(x, 0)$. And $x \mapsto (x, 0)$ is a bijection from
$\mathbb{R}$ onto $L$. $\blacksquare$
