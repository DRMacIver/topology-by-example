---
name: 'Compact point closures in finite-dimensional $T_{1/2}$ spaces'
kind: implication
hypotheses: [finite-dimensional, t-half]
conclusion: compact-point-closures
status: lean
lean: TopologyByExample.CompactPointClosures.of_half
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md)
[$T_{1/2}$](../properties/t-half.md) space has
[compact point closures](../properties/compact-point-closures.md).

## Proof

If $x$ is not closed, choose $y\ne x$ in $\overline{\{x\}}$.
Then $\{y\}$ cannot be open, so it is closed. Thus each point
specialises to a closed point and the
[finite-dimensional criterion](finite-dimensional-compact-point-closures.md)
applies. $\blacksquare$
