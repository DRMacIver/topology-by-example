---
name: Arcless hereditarily decomposable continuum
aliases: [iterated radial sine continuum]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SineInsertionConstruction.Space
  module: TopologyByExample.Spaces.ArclessDecomposableProperties
references:
  - {source: nadler-continuum-theory, locator: "2.27, pp. 28–30 (sine-insertion method)"}
forms:
  subject: the iterated radial sine continuum
---
## Definition

A *continuum* is a nonempty compact connected Hausdorff space. A continuum
is *hereditarily decomposable* if each of its nondegenerate subcontinua
is the union of two proper subcontinua. It is *arcless* if it contains no
subspace homeomorphic to $I$.

For a compact metric space $(X,d)$ and a countable set $D\subseteq X$,
form the simultaneous sine resolution
$$R_D(X)=\left\{(x,u)\in X\times[-1,1]^D:
u(a)=\sin(1/d(x,a))\text{ whenever }a\in D\text{ and }x\ne a\right\}.$$
Give it the product subspace topology and let $p_D(x,u)=x$.
Over each $a\in D$, the coordinate $u(a)$ is free and all other
coordinates are fixed. This fibre is a copy of $[-1,1]$.
Let $D'$ consist of the points with rational height on these inserted
intervals.

Start with $X_0=I$ and its rational-coordinate points $D_0$.
Recursively set $X_{n+1}=R_{D_n}(X_n)$ and $D_{n+1}=D_n'$,
choosing a compatible metric on each new compact metrizable space.
Write $p_n:X_{n+1}\to X_n$ for the projection.
The *iterated radial sine continuum* is
$$M=\{(x_n)\in\prod_{n\ge0}X_n:p_n(x_{n+1})=x_n\text{ for every }n\},$$
with the product subspace topology.

## Description

The space $M$ is [compact](compact.md), [connected](connected.md),
[metrizable](metrizable.md) and nondegenerate: its projection onto
$X_0=I$ is onto. Every path in it is
[constant](totally-path-disconnected.md), so it is
[arcless](results/arcless.md). Yet it is
[hereditarily decomposable](results/hereditarily-decomposable.md), and
in particular has a [cover by two proper subcontinua](results/decomposable.md).
It is [not locally connected](locally-connected.md) and
[not biconnected](biconnected.md).
