---
name: 'Every $T_0$ nodec space is a D-space in the sense of van Douwen'
kind: implication
hypotheses: [t0, nodec]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.NodecSpace.vanDouwenD_of_t0
---
## Statement

Every [$T_0$](../properties/t0.md) [nodec](../properties/nodec.md)
space is a [D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).

## Proof

Let $N$ be an open neighbourhood assignment on $X$. Restrict it to
the subspace $C$ of closed nonisolated points, by taking $N(x)\cap C$
for $x\in C$. This subspace is $T_1$ and
[nodec](subspace-nodec.md), so the
[$T_D$ case](nodec-td-imply-van-douwen-d-space.md)
gives a discrete $D\subseteq C$ whose assigned neighbourhoods
cover $C$. The set $D$ is [closed in $X$](nodec-discrete-closed-points.md).

The closed set $R=X\setminus\bigcup_{d\in D}N(d)$ contains no point
of $C$. It cannot contain any nonclosed point, since the closure of
such a point [meets $C$](nodec-t0-strict-specialisations.md). Thus
$R$ consists of isolated points. The union $D\cup R$ is closed and
discrete, and its assigned neighbourhoods cover $X$. $\blacksquare$
