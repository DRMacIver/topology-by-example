---
name: Separation properties of wedges of copies
kind: transfer
operator: wedge-of-copies
clauses:
  - [~arg1.t1, ~arg1.t2, ~arg2.t2, result.t2]
  - [~arg1.t1, ~result.t2, arg1.t2]
  - [~arg1.t1, ~result.t2, arg2.t2]
  - [~arg1.t1, ~arg1.urysohn, ~arg2.urysohn, result.urysohn]
  - [~arg1.t1, ~result.urysohn, arg1.urysohn]
  - [~arg1.t1, ~result.urysohn, arg2.urysohn]
  - [~arg1.t1, ~arg1.functionally-hausdorff, ~arg2.functionally-hausdorff, result.functionally-hausdorff]
  - [~arg1.t1, ~result.functionally-hausdorff, arg1.functionally-hausdorff]
  - [~arg1.t1, ~result.functionally-hausdorff, arg2.functionally-hausdorff]
  - [~arg1.t1, ~arg1.regular, ~arg2.regular, result.regular]
  - [~arg1.t1, ~result.regular, arg1.regular]
  - [~arg1.t1, ~result.regular, arg2.regular]
  - [~arg1.t1, ~arg1.completely-regular, ~arg2.completely-regular, result.completely-regular]
  - [~arg1.t1, ~result.completely-regular, arg1.completely-regular]
  - [~arg1.t1, ~result.completely-regular, arg2.completely-regular]
conditions: [arg1.nontrivial, arg2.nonempty]
status: lean
lean: TopologyByExample.WedgeOfCopies.completelyRegularSpace_iff
lean_proof: "⟨fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact (TopologyByExample.WedgeOfCopies.t2Space_iff (X := X) (L := Y)).2 ⟨h1, h2⟩, fun h0 h1 ↦ by have := h0; have := h1; exact ((TopologyByExample.WedgeOfCopies.t2Space_iff (X := X) (L := Y)).1 h1).1, fun h0 h1 ↦ by have := h0; have := h1; exact ((TopologyByExample.WedgeOfCopies.t2Space_iff (X := X) (L := Y)).1 h1).2, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact (TopologyByExample.WedgeOfCopies.t25Space_iff (X := X) (L := Y)).2 ⟨h1, h2⟩, fun h0 h1 ↦ by have := h0; have := h1; exact ((TopologyByExample.WedgeOfCopies.t25Space_iff (X := X) (L := Y)).1 h1).1, fun h0 h1 ↦ by have := h0; have := h1; exact ((TopologyByExample.WedgeOfCopies.t25Space_iff (X := X) (L := Y)).1 h1).2, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact (TopologyByExample.WedgeOfCopies.functionallyHausdorffSpace_iff (X := X) (L := Y)).2 ⟨h1, h2⟩, fun h0 h1 ↦ by have := h0; have := h1; exact ((TopologyByExample.WedgeOfCopies.functionallyHausdorffSpace_iff (X := X) (L := Y)).1 h1).1, fun h0 h1 ↦ by have := h0; have := h1; exact ((TopologyByExample.WedgeOfCopies.functionallyHausdorffSpace_iff (X := X) (L := Y)).1 h1).2, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact (TopologyByExample.WedgeOfCopies.regularSpace_iff (X := X) (L := Y)).2 ⟨h1, h2⟩, fun h0 h1 ↦ by have := h0; have := h1; exact ((TopologyByExample.WedgeOfCopies.regularSpace_iff (X := X) (L := Y)).1 h1).1, fun h0 h1 ↦ by have := h0; have := h1; exact ((TopologyByExample.WedgeOfCopies.regularSpace_iff (X := X) (L := Y)).1 h1).2, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact (TopologyByExample.WedgeOfCopies.completelyRegularSpace_iff (X := X) (L := Y)).2 ⟨h1, h2⟩, fun h0 h1 ↦ by have := h0; have := h1; exact ((TopologyByExample.WedgeOfCopies.completelyRegularSpace_iff (X := X) (L := Y)).1 h1).1, fun h0 h1 ↦ by have := h0; have := h1; exact ((TopologyByExample.WedgeOfCopies.completelyRegularSpace_iff (X := X) (L := Y)).1 h1).2⟩"
---
## Statement

Let $X$ be a [T₁ space](../properties/t1.md) with at least two points, let $L$ be a nonempty space, and let $X\bowtie L$ be the [wedge of copies](../operators/wedge-of-copies.md) of $X$ over $L$. The wedge is [Hausdorff](../properties/t2.md), [Urysohn](../properties/urysohn.md), [functionally Hausdorff](../properties/functionally-hausdorff.md), [regular](../properties/regular.md) or [completely regular](../properties/completely-regular.md) if and only if both $X$ and $L$ have the same property.

## Proof

The wedge contains subspaces homeomorphic to $X$ and to $L$, by the [description of the wedge](../operators/wedge-of-copies.md). All five properties pass to subspaces.

For the converse, let $X$ and $L$ have the property in question. Two distinct points of the wedge either have different projections to $X$, or they are $[x,l]$ and $[x,m]$ with $x\ne x_0$ and $l\ne m$. For $A\subseteq X$ and $B\subseteq L$ let $[A,B]$ be the set of all $[x,l]$ with $x\in A$ and $l\in B$. If $x_0\notin A$ and $A$ and $B$ are open, then $[A,B]$ is open. If $x_0\notin A$ and $A$ and $B$ are closed, then $[A,B]$ is closed, because its complement is the union of $\pi^{-1}(X\setminus A)$ and $[X\setminus\{x_0\},L\setminus B]$.

*Hausdorff and Urysohn spaces.* Points with different projections are separated by the inverse images under $\pi$ of disjoint open sets, or of neighbourhoods with disjoint closures. For $[x,l]$ and $[x,m]$ take disjoint open neighbourhoods $B$ and $C$ of $l$ and $m$. The sets $[X\setminus\{x_0\},B]$ and $[X\setminus\{x_0\},C]$ are disjoint open neighbourhoods. In the Urysohn case take $B$ and $C$ with disjoint closures and an open neighbourhood $A$ of $x$ with $x_0\notin\overline A$. The sets $[\overline A,\overline B]$ and $[\overline A,\overline C]$ are disjoint closed neighbourhoods.

*Regular spaces.* If $U$ is a neighbourhood of the vertex, it contains $\pi^{-1}(V)$ for a neighbourhood $V$ of $x_0$. Since $X$ is regular, there is a closed neighbourhood $K\subseteq V$ of $x_0$, and $\pi^{-1}(K)$ is a closed neighbourhood of the vertex in $U$. A neighbourhood of $[x,l]$ with $x\ne x_0$ contains some $[A,B]$ with closed neighbourhoods $A$ of $x$ and $B$ of $l$ and with $x_0\notin A$. This set is a closed neighbourhood of $[x,l]$.

*Functions.* Let $f:X\to[0,1]$ and $g:L\to[0,1]$ be continuous with $f(x_0)=0$. Then $h([x,l])=f(x)g(l)$ defines a continuous function on the wedge. It is continuous off the vertex, where the space is a product. It is continuous at the vertex because $0\le h\le f\circ\pi$.

Let $X$ and $L$ be functionally Hausdorff. Two points with different projections are separated by a function of the form $f\circ\pi$. For $[x,l]$ and $[x,m]$ take $f$ with $f(x)=1$ and $g$ with $g(l)=0$ and $g(m)=1$. Then $h$ separates the two points.

Let $X$ and $L$ be completely regular, and let $U$ be an open neighbourhood of a point $z$. If $z$ is the vertex, let $V$ be a neighbourhood of $x_0$ with $\pi^{-1}(V)\subseteq U$. A function that is $0$ at $x_0$ and $1$ off $V$, composed with $\pi$, is $0$ at $z$ and $1$ off $U$. If $z=[x,l]$ with $x\ne x_0$, then $U$ contains a set $[A,B]$ with neighbourhoods $A$ of $x$ and $B$ of $l$ and with $x_0\notin A$. Take $f$ with $f(x)=1$ and $f=0$ off $A$, and $g$ with $g(l)=1$ and $g=0$ off $B$. Then $1-h$ is $0$ at $z$ and $1$ off $U$. $\blacksquare$
