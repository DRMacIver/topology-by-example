---
name: Convex extension of Vaughan's space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ConvexVaughanExtension
  module: TopologyByExample.Spaces.ConvexVaughanExtension
forms:
  subject: the convex extension of Vaughan's space
---
## Definition

Let $V$ be [Vaughan's space](../vaughan-space/index.md). For $\alpha<\omega_1$ let $V_\alpha$ be the set of its points of rank at most $\alpha$. This set is [compact and open](../vaughan-space/results/initial-parts-compact.md), hence also closed, and it is [countable](../vaughan-space/results/countable-compact-neighbourhoods.md). Let $\mathcal B$ be the set of all open and closed subsets of $V$. For $\alpha<\omega_1$ let $E_\alpha$ be the set of all functions $p\colon\mathcal B\to[0,1]$ such that

- $p(V_\beta)\le p(V_\gamma)$ for all $\beta\le\gamma<\omega_1$,
- $0\le p(A)-p(A\cap V_\beta)\le1-p(V_\beta)$ for all $A\in\mathcal B$ and $\beta<\omega_1$, and
- $p(V_\alpha)=1$.

The space is the union $E=\bigcup_{\alpha<\omega_1}E_\alpha$, as a subspace of the product $\mathbb R^{\mathcal B}$.

For $x\in V$ let $\delta_x(A)=1$ if $x\in A$ and $\delta_x(A)=0$ otherwise. If $x$ has rank $\alpha$, then $\delta_x\in E_\alpha$.

## Description

If $\alpha\le\beta$, then $E_\alpha\subseteq E_\beta$, by the first condition. Each set $E_\alpha$ is a closed subset of the cube $[0,1]^{\mathcal B}$, so it is compact. The conditions are preserved by convex combinations, and any two points of $E$ lie in a common set $E_\alpha$. So $E$ is convex. It is therefore [path connected](path-connected.md) and [locally path connected](locally-path-connected.md).

As a subspace of a product of lines, $E$ is $T_1$ and [completely regular](completely-regular.md). It is [ω-bounded](omega-bounded.md) and [first countable](first-countable.md). The map $x\mapsto\delta_x$ is a [homeomorphism of $V$ onto a closed subspace](results/vaughan-closed-copy.md), and $V$ is not normal. So $E$ is [not normal](normal.md).

The points $\delta_x$ are extreme points of $E$, and [the other points of $E$ are dense](results/complement-of-copy-dense.md).
