---
value: false
status: lean
lean: TopologyByExample.Fedorchuk77Conn.not_locallyConnectedSpace
lean_proof: "TopologyByExample.Fedorchuk77Conn.not_locallyConnectedSpace required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one"
---
Let $A$ be a member of the splitting family such that $A$ and $\mathbb N\setminus A$ are infinite. At some stage a point $p$ of a connected space $Z$ with more than one point is resolved into $[0,1]$ by an oscillation governed by $A$. This means the following. There is a continuous function $d\colon Z\to[0,1]$ that vanishes only at $p$. There is a continuous function $h\colon Z\setminus\{p\}\to[0,1]$ such that $h(z)$ depends only on $d(z)$, and $h(z)=1$ if $d(z)=\frac1{2n+1}$ with $n\in A$, while $h(z)=0$ if $d(z)=\frac1{2n+1}$ with $n\notin A$. The space $X$ maps continuously onto the resolution. So there is a continuous surjection $\pi\colon X\to Z$ and a continuous function $g\colon X\to[0,1]$ with $g(x)=h(\pi(x))$ whenever $\pi(x)\ne p$.

Let $\delta=d\circ\pi$. If $\delta(x)>0$, then $g(x)$ depends only on $\delta(x)$. Since $Z$ is connected and has more than one point, $d$ takes all sufficiently small values $\frac1{2n+1}$. The sets $A$ and $\mathbb N\setminus A$ are infinite, so $g$ takes both values $0$ and $1$ at points where $\delta$ is positive and arbitrarily small. The space is [compact](compact.md), so it is not locally connected by the theorem on [oscillating functions on compact locally connected spaces](../../theorems/compact-oscillating-function-not-locally-connected.md). $\blacksquare$
