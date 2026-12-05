---
value: true
status: lean
lean: instance
---
Each of $u_+(C)$ and $u_-(C)$ is connected, since it is a continuous image of
the [connected space $C$](../complete-erdos-dispersion-space/has-dispersion-point.md).
They share $u_+(p)=u_-(p)$, so their union $X$ is connected.

Let $A\subseteq X\setminus\{u_+(p)\}$ be connected. Projection onto $C$
sends $A$ to a connected subset of $C\setminus\{p\}$, which has at most
one point because $p$ is a dispersion point of $C$. If $A$ is nonempty,
it therefore lies in a single fibre of the projection. Every fibre has
at most two points, and a finite connected subspace of a metric space has
at most one point. Thus $A$ has at most one point, including when it is empty.
The complement of $u_+(p)$ is totally disconnected. $\blacksquare$
