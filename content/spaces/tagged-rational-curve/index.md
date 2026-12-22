---
name: 'Tagged rational curve'
aliases: []
cross_ids: {}
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.TaggedRationalCurve.nonempty}
lean:
  type: TopologyByExample.TaggedRationalCurve
  module: TopologyByExample.Spaces.TaggedRationalCurve
forms:
  subject: 'the tagged rational curve'
---
## Definition

Let $N$ be the set of all families $x=(x_j)_{j\in\mathbb R}$ of real numbers such that $x_j=\sqrt2$ for all but countably many $j$ and $x_j$ is rational for at most one $j$. Give $N$ the topology of a subspace of the product $\mathbb R^{\mathbb R}$. A *box* is a set
$$B=\{x\in N:r_j<x_j<s_j\text{ for all }j\in F\},$$
where $F\subseteq\mathbb R$ is finite and $r_j<s_j$ are rational numbers for $j\in F$. The boxes form a base for $N$.

Let $N_1$ be the set of points of $N$ with a rational coordinate, and let $N_0=N\setminus N_1$. For $j\in\mathbb R$ and $q\in\mathbb Q$ put $N_{j,q}=\{x\in N:x_j=q\}$. These sets are nonempty and pairwise disjoint, and their union is $N_1$.

The space $X$ consists of the points of $N$ and the following further points, all distinct:

* a point $c_{j,q}$ for each $j\in\mathbb R$ and $q\in\mathbb Q$;
* two points $d_x$ and $\ell_x$ for each $x\in N_1$;
* a point $\omega$.

For $x\in N_1$ write $c(x)$ for the point $c_{j,q}$ with $x\in N_{j,q}$. A set $U\subseteq X$ is open if $U=X$, or if $\omega\notin U$, the set $U\cap N$ is open in $N$, and $\ell_x\in U$ implies $x,c(x),d_x\in U$. These sets are closed under unions and finite intersections, so they form a topology.

So $N$ is an open subspace of $X$, the points $c_{j,q}$ and $d_x$ are isolated, and $X$ is the only neighbourhood of $\omega$. The sets
$$\{\ell_x,c(x),d_x\}\cup V,$$
where $V$ is an open neighbourhood of $x$ in $N$, form a neighbourhood base at $\ell_x$.

## Description

The space is [compact](compact.md) and [ultraconnected](ultraconnected.md), because the only neighbourhood of $\omega$ is $X$. It is [Fréchet–Urysohn](frechet-urysohn.md), but the point of $N$ with all coordinates $\sqrt2$ has [no countable local $\pi$-base](countable-pi-character.md). The isolated points restrict the homeomorphisms: one which fixes $c_{j,q}$ maps $N_{j,q}$ onto itself. As a result the [homeomorphism group is a topological group](compact-open-homeo-group.md) in the compact-open topology, although $X$ has only [finitely many orbits](finitely-many-orbits.md) under it.
