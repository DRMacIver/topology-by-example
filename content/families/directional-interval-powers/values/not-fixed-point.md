---
property: fixed-point-property
value: false
status: lean
lean: TopologyByExample.DirectionalInterval.not_fixedPoint
lean_proof: 'TopologyByExample.DirectionalInterval.not_fixedPoint ι'
---
Set $m=1/2$ and $g(t)=m-|t-m|/2$. On $D$ define
$$
f(p)=
\begin{cases}
L(m)&p=O(m),\\
O(g(\pi p))&p\ne O(m).
\end{cases}
$$
All levels $g(t)$ are interior. Away from $O(m)$ the exceptional
input can be excluded by the [$T_1$ property](t1.md), and the
ordinary formula is continuous there. In the sector of $O(m)$
every other point has level different from $m$, so its image is
strictly below $m$. Since $g$ is continuous, this gives continuity
at $O(m)$ too.

The equation $g(t)=t$ has the sole solution $m$, and none of the
three labels at $m$ is fixed. Applying $f$ in every coordinate
gives a continuous selfmap of the nonempty power with no fixed point. $\blacksquare$
