---
value: false
status: lean
lean: TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
---
## Proof

Every [compact subset of $A$ is totally disconnected](results/compact-disconnected.md).
If $A$ were σ-compact, the theorem on
[connected spaces with compact totally disconnected covers](../../theorems/connected-compact-totally-disconnected-cover.md)
would make $A$ have at most one point. But $A$ meets both the vertical line
through $0$ and the vertical line through $1$, by its
[intersection property](results/meets-continua.md). These lines are disjoint.
This is a contradiction. $\blacksquare$
