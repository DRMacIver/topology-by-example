---
name: Cofinite cube
construction: base
lean:
  type: TopologyByExample.CofiniteCube.Space
  module: TopologyByExample.Spaces.CofiniteCube
forms:
  subject: the cofinite cube
---
## Definition

Let $I=[0,1]$. A test is a triple $(L,R,M)$ of pairwise disjoint closed
subsets of $I$ with $0\in L$ and $1\in R$. Let $J$ be the product of
$\mathbb R$ with the set of tests. Give
$C=\mathbb R\times(I\sqcup\{*\})$ the cofinite topology and take
the cube $C^J$ with the product topology.

## Description

This [compact](compact.md) [$T_1$](t1.md) cube is
[hyperconnected](hyperconnected.md) and [bihomogeneous](bihomogeneous.md).
It is [locally arc connected](locally-arc-connected.md) and has a
[basis of compact open sets](compact-open-basis.md), yet its
[tightness is uncountable](countable-tightness.md).
