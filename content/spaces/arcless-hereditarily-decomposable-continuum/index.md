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

A *continuum* is a nonempty compact connected Hausdorff space, and a *subcontinuum* is a nonempty compact connected subspace; a continuum is *nondegenerate* if it has at least two points. A continuum is *hereditarily decomposable* if every nondegenerate subcontinuum is the union of two proper subcontinua, and *arcless* if it contains no subspace homeomorphic to $I$.

Given a compact metric space $(X, d)$ and a countable subset $D \subseteq X$, define its *simultaneous sine resolution* at $D$ to be the subspace
$$R_D(X) = \left\{(x, u) \in X \times [-1, 1]^D : u(a) = \sin(1/d(x, a)) \text{ whenever } a \in D \text{ and } x \ne a\right\},$$
equipped with the product subspace topology, together with the coordinate projection $p_D : R_D(X) \to X$, $p_D(x, u) = x$.

Over each $x \in X \setminus D$, every coordinate $u(a)$ is determined as $\sin(1/d(x, a))$, so the fibre $p_D^{-1}(x)$ is a singleton. Over each $a \in D$, the coordinate $u(a) \in [-1, 1]$ is free while every other coordinate $u(b)$ ($b \in D \setminus \{a\}$) is fixed to $\sin(1/d(a, b))$, so the fibre $p_D^{-1}(a)$ is homeomorphic to $[-1, 1]$ via $(a, u) \mapsto u(a)$. Call the fibres $p_D^{-1}(a)$ ($a \in D$) the *inserted intervals* and $u(a)$ the *height* of $(a, u)$ in $p_D^{-1}(a)$, and let
$$D' = \{(a, u) \in R_D(X) : a \in D,\ u(a) \in \mathbb{Q} \cap [-1, 1]\}$$
be the countable set of points of rational height on the inserted intervals.

Construct a sequence of compact metric spaces $(X_n, d_n)$ and countable subsets $D_n \subseteq X_n$ recursively as follows. Start with $X_0 = I$ (with its usual metric) and $D_0 = I \cap \mathbb{Q}$. Given $(X_n, d_n)$ and a countable set $D_n \subseteq X_n$, set $X_{n+1} = R_{D_n}(X_n)$ and $D_{n+1} = D_n'$. Because $D_n$ is countable, $X_{n+1}$ is a closed subspace of the compact metrizable countable product $X_n \times [-1, 1]^{D_n}$, so $X_{n+1}$ is compact and metrizable; choose a compatible metric $d_{n+1}$ on $X_{n+1}$ and write $p_n = p_{D_n} : X_{n+1} \to X_n$ for the bonding projection.

The **iterated radial sine continuum** is the inverse limit
$$M = \left\{(x_n)_{n \in \mathbb{N}} \in \prod_{n \in \mathbb{N}} X_n : p_n(x_{n+1}) = x_n \text{ for every } n \in \mathbb{N}\right\},$$
with the subspace topology inherited from $\prod_{n \in \mathbb{N}} X_n$.

## Description

The space $M$ is [compact](compact.md), [connected](connected.md), [metrizable](metrizable.md), [second countable](second-countable.md) and nondegenerate: every bonding map $p_n$ is surjective, so the coordinate projection $M \to X_0 = I$ is surjective. Every path in $M$ is [constant](totally-path-disconnected.md), so $M$ is [arcless](results/arcless.md). Yet $M$ is [hereditarily decomposable](results/hereditarily-decomposable.md), and in particular admits a [cover by two proper subcontinua](results/decomposable.md). It is [not locally connected](locally-connected.md) and [not biconnected](biconnected.md). Every continuous map of $M$ to itself [has a fixed point](fixed-point-property.md).
