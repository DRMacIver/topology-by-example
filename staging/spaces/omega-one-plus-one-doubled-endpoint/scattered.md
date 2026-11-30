---
value: true
status: lean
lean: TopologyByExample.OmegaOnePlusOneDoubledEndpoint.scatteredSpace
---
Let $\pi : X \to [0, \omega_1]$ send $[\alpha, k]$ to $\alpha$; it is well defined, and continuous
since $\pi \circ \varphi_0$ and $\pi \circ \varphi_1$ are the identity. Each fibre of $\pi$ has at
most two points. The space $[0, \omega_1]$ is scattered, since
[$\omega_1$ is scattered](../omega-one/scattered.md) and
[so is its one-point compactification](../../theorems/one-point-compactification-scattered.md).

Let $S \subseteq X$ be nonempty. Then $\pi(S)$ is nonempty, so it has a point $\alpha$ with a
neighbourhood $V$ in $[0, \omega_1]$ such that $V \cap \pi(S) = \{\alpha\}$. Choose $x \in S$ with
$\pi(x) = \alpha$, and let $F$ be the set of points of $S$ other than $x$ in the fibre over
$\alpha$; it has at most one point, so it is closed, as [$X$ is T₁](t1.md). Then
$\pi^{-1}(V) \setminus F$ is a neighbourhood of $x$, and a point $z$ of $S$ in it has
$\pi(z) \in V \cap \pi(S)$, so $\pi(z) = \alpha$, and $z \notin F$, so $z = x$. So $x$ is isolated
in $S$. $\blacksquare$
