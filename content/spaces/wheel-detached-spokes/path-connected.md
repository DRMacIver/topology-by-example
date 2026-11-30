---
value: false
status: lean
lean: TopologyByExample.WheelDetachedSpokes.not_pathPreconnectedSpace
---
We show that no path joins $u_0$ to the hub $o$. Suppose that $\gamma : [0, 1] \to W$ is such a path,
and let $Z = \{t : \gamma(t) \in A_0\}$. It is closed, since $A_0$ is compact, and it contains $0$.

It is also open. Let $t \in Z$. Points of $A_0$ are at distance at least $1/2$ from $o$, so some
interval $J$ open in $[0, 1]$ around $t$ is mapped into the set of points at distance more than
$1/(2\sqrt 2)$ from $o$. Then $\gamma(J)$ is a connected subset of $W$ not containing $o$, so, as
shown in the proof that [$W$ is not locally connected](locally-connected.md), it lies in one spoke,
which must be $A_0$ since it contains $\gamma(t)$. So $J \subseteq Z$.

Since $[0, 1]$ is connected, $Z = [0, 1]$, so $\gamma(1) = o \in A_0$, which is false. $\blacksquare$
