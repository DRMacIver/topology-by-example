---
name: 'Compact point closures in finite-dimensional D-spaces'
kind: implication
hypotheses: [finite-dimensional, van-douwen-d-space]
conclusion: compact-point-closures
status: lean
lean: TopologyByExample.Escape.kernel_points
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
has [compact point closures](../properties/compact-point-closures.md).

## Proof

For $x\in X$, assign $X$ to the points of $\overline{\{x\}}$ and
its complement to all other points. A closed discrete kernel must
meet $\overline{\{x\}}$ to cover $x$. Each point of the kernel
is closed, so the [finite-dimensional criterion for closed specialisations](finite-dimensional-compact-point-closures.md)
applies. $\blacksquare$
