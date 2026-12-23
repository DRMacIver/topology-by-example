---
property: connected
value: true
status: lean
lean: TopologyByExample.CodedPoints.preconnectedSpace
---
We show more generally: *let $\Delta\subseteq\Gamma$ be finite, let $I_c\subseteq[0,1]$ be a connected open set for each $c\in\Delta$, and let $B\subseteq T$ be countable. Then $W=\{t\in T\setminus B:t(c)\in I_c\text{ for all }c\in\Delta\}$ is empty or connected.* The statement on the space is the case $\Delta=B=\varnothing$.

By the third fact in the [description of the space](../index.md) the set $W$ is open. We regard $T$ as a dense subspace of $[0,1]^{\Gamma}$ and apply the theorem on [connected open sets in dense subspaces of powers](../../../theorems/dense-subspace-power-connected-sets.md). Let $s,t\in W$, and let $J\subseteq\Gamma$ be countable. Let $P$ be the set of all $z\in[0,1]^{\Gamma}$ with $z(c)\in I_c$ for all $c\in\Delta$, and let $k_0$ be a number that is not less than the heights of the elements of $\Delta$. The set $P$ is connected, and hence so are the sets $P_k=\{z^{(k)}:z\in P\}$ for $k\ge k_0$. They are contained in $P$, and they all contain $s^{(k_0)}$. So their union $\Phi_0$ is connected. The functions $s^{(k)}$ converge to $s$ for $k\to\infty$, and the same is true for $t$. So $\Phi=\Phi_0\cup\{s,t\}$ is contained in the closure of $\Phi_0$, and it is connected.

It remains to show that each $f\in\Phi$ agrees on $J$ with a point of $W$. This is clear for $s$ and $t$. If $f=z^{(k)}$ with $z\in P$ and $k\ge k_0$, then by the first fact in the description there is a point $r\in T\setminus B$ that agrees with $z^{(k)}$ on $J\cup\Delta$. It is in $W$. $\blacksquare$
