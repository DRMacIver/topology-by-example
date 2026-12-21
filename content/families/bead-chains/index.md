---
name: Two-sided chains of finite spaces
parameters: 'a finite topological space $X$ and a marked point $p\in X$'
conditions:
  - id: t0
    statement: '$X$ is $T_0$'
    lean: '(T0Space X)'
  - id: aspherical
    statement: '$X$ is aspherical'
    lean: '(TopologyByExample.AsphericalSpace X)'
  - id: acyclic
    statement: '$X$ is acyclic'
    lean: '(TopologyByExample.AcyclicSpace X)'
  - id: nonabelian
    statement: 'the fundamental group of $X$ is nonabelian at some point'
    lean: '¬TopologyByExample.AbelianFundamentalGroupSpace X'
  - id: rational
    statement: '$X$ is rationally acyclic'
    lean: '(TopologyByExample.RationallyAcyclicSpace X)'
  - id: nonzero
    statement: '$X$ has nonzero first integral homology'
    lean: '¬TopologyByExample.TrivialFirstHomologySpace X'
lean:
  binders: '(X : Type) [TopologicalSpace X] [Finite X] (p : X)'
  space: TopologyByExample.BeadChain p
  module: TopologyByExample.Spaces.BeadAspherical
forms:
  subject: a two-sided chain of finite spaces
---
## Definition

For each integer $i$ take a copy $X_i$ of $X$, with marked point
$p_i$. Add a point $e_i$ between each $X_i$ and $X_{i+1}$. Declare
a set open when its trace on each copy is open and it contains
both $e_{i-1}$ and $e_i$ whenever it contains $p_i$. These conditions
are preserved by arbitrary unions and finite intersections.

The open blocks $B_i=X_i\cup\{e_{i-1},e_i\}$ cover the chain.
Consecutive blocks meet in a single point, and all other pairs are
disjoint.

## Description

Integer translations give [finitely many orbits](values/finitely-many-orbits.md).
The overlap of the blocks bounds the
[covering dimension](values/finite-dimensional.md) by $2|X|+1$.
If $X$ is acyclic,
[so is the chain](values/acyclic.md). If instead $X$ has nonzero first
integral homology, the chain has
[infinitely generated homology](values/finitely-generated-homology.md).
