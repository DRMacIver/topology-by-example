---
name: The complement is not sigma compact
status: lean
lean: TopologyByExample.BernsteinPlane.not_sigmaCompactSpace_compl
---
## Statement

The subspace $\mathbb R^2\setminus A$ is not σ-compact.

## Proof

Write $B=\mathbb R^2\setminus A$. Like $A$, the set $B$ is
[dense](density.md) and [meets every nondegenerate closed connected plane set](complement-meets-continua.md).
If two open plane sets separated $B$, density would make them disjoint.
The [plane separation theorem](../../../theorems/plane-open-separation-continuum.md)
would give a nondegenerate compact connected set outside their union,
contradicting the intersection property. Thus $B$ is connected.

Every compact subset $K$ of $B$ is totally disconnected. Indeed, the plane
closure of a connected subset of $K$ is compact, connected and contained in
$K$. If it were nondegenerate, it would [meet $A$](meets-continua.md), a
contradiction.

If $B$ were σ-compact, the theorem on
[connected spaces with compact totally disconnected covers](../../../theorems/connected-compact-totally-disconnected-cover.md)
would make $B$ have at most one point. But $B$ meets the two disjoint vertical
lines through $0$ and $1$. This is a contradiction. $\blacksquare$
