---
name: 'Submaximal spaces are semilocally simply connected'
kind: implication
hypotheses: [submaximal]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.SubmaximalSpace.semiSimple
---
## Statement

Every [submaximal](../properties/submaximal.md) space is
[semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

Write $I$ for the open set of isolated points. Fix $x\in X$ and put
$U=X\setminus(\partial I\setminus\{x\})$. The removed set has empty
interior, so its complement is dense and hence open.
Thus $U$ is an open neighbourhood of $x$.

Let $S\subseteq U$ be connected, contain $x$ and lie in a compact set.
Only [finitely many points](submaximal-compact-nonisolated.md) of $S$
are nonisolated in $X$. Suppose $y\in S\setminus\{x\}$ is one of them.
Then $y$ is outside $\overline I$. The other nonisolated points of $S$
form a finite set of [closed points](submaximal-implies-t-half.md).
Removing them and $\overline I$ isolates $y$ in $S$, so $\{y\}$ is
clopen in $S$, a contradiction.

Consequently each $y\in S\setminus\{x\}$ is isolated in $X$. Its closure
in $S$ must contain $x$, since otherwise it would again be clopen.
In particular every point of $S$ specialises to $x$.

Take $S$ to be the image of any loop in $U$ based at $x$. The loop
therefore lies in the subspace of all points specialising to $x$.
This subspace has a [focal point](../properties/has-focal-point.md) at $x$,
so is [contractible](has-focal-point-implies-contractible.md). The loop contracts there through loops based at $x$. $\blacksquare$
