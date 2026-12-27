---
name: 'Continuous roots across an arbitrary zero set'
kind: general
concerns: {properties: [locally-path-connected, simply-connected]}
status: lean
lean: TopologyByExample.exists_continuous_root_of_simplyConnected_components
---
## Statement

Let $X$ be [locally path connected](../properties/locally-path-connected.md), $g:X\to\mathbb C$ continuous
and $n$ a positive integer. If each component of $\{g\ne 0\}$ is
[simply connected](../properties/simply-connected.md), then $g$ has a continuous $n$th root.

## Proof

Each component of the nonzero set is open. Choose on it a lift
of $g$ through the covering $w\mapsto w^n$ of the punctured plane.
The lifts together give a continuous function $f$ on $\{g\ne 0\}$.
Set $f=0$ on the remaining points. The equality $|f|^n=|g|$ gives
continuity at every zero, even where infinitely many components accumulate. $\blacksquare$
