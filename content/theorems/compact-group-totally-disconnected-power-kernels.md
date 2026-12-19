---
name: Small totally disconnected subgroups in compact groups without Hilbert cubes
kind: general
status: lean
lean: TopologyByExample.LocalGroup.exists_totallyDisconnected_isolatesPowers
concerns:
  properties: [compact, t2, first-countable, admits-topological-group-structure, totally-disconnected]
  spaces: [hilbert-cube]
---
## Statement

Let $G$ be a [first-countable](../properties/first-countable.md)
[compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
topological group containing no closed copy of the
[Hilbert cube](../spaces/hilbert-cube/index.md). Every neighbourhood
of $1$ contains a [totally disconnected](../properties/totally-disconnected.md)
closed subgroup $N$ with an open neighbourhood $W$ of $N$ such that
$$
N=\{x\in G:x^j\in W\text{ for every }j\ge 0\}.
$$

## Proof

Suppose that some neighbourhood $V$ contains no such subgroup.
[Small closed subgroups detected by powers](compact-group-power-kernels.md)
exist in every identity neighbourhood. Choose one, $H_0$, in $V$.
Let $(U_n)$ be a countable neighbourhood base at $1$.

Given a closed subgroup $H_n$ detected by powers and contained in $V$,
it cannot be totally disconnected. By the
[arc theorem for closed subgroups](compact-group-arc-in-subgroup.md),
there are an arc $\gamma_n:[0,1]\to H_n$ and a continuous finite-dimensional
unitary representation $\rho_n$ of $G$ separating its points. Choose
a closed subgroup $B_n\subseteq U_n$ detected by powers and set
$$
H_{n+1}=H_n\cap B_n\cap\ker\rho_n.
$$
This subgroup is again detected by powers, since unitary kernels have
that property and it is preserved by finite intersections. The points
of $\gamma_n$ lie in distinct left cosets of $H_{n+1}$.

The subgroups have trivial intersection since $H_{n+1}\subseteq U_n$.
[Ordered products of the arcs](compact-group-cube-from-arcs.md) give
a closed embedding of the Hilbert cube, a contradiction. $\blacksquare$
