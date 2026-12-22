---
name: Hofmann–Lawson core-compact non-locally-compact space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.HofmannLawsonSpace
  module: TopologyByExample.Spaces.DomainTheoryFrontierSpaces
forms:
  subject: the Hofmann–Lawson core-compact non-locally-compact space
---
## Definition

A subspace of the product of $[0, 1]$ with its Euclidean topology and $(0, 1)$ with the lower-ray
topology (whose proper nonempty open sets are $(0, a)$ for $a \in (0, 1)$), consisting of all
pairs $(x, y)$ such that $x\in S$ if and only if $y \in \mathbb{Q}$. Here $S\subseteq[0,1]$ is a set with the
following property. For all rationals $0\le c<d\le1$ and every family $(F_q)_{q\in\mathbb Q}$ of closed subsets of
$\mathbb R$ there is $x\in[c,d]$ such that $x\in S$ if and only if there is no greatest rational $q$ with $x\in F_q$.

Such a set exists, because there are only continuum many triples $(c,d,(F_q)_{q\in\mathbb Q})$. Choose distinct
points $x\in[c,d]$ for them recursively, and decide at each chosen point whether it belongs to $S$.

## Description

This space is [T₀](t0.md), [second-countable](second-countable.md),
[core-compact](core-compact.md) and [coherent](coherent.md), yet [not locally compact](locally-compact.md):
[every compact subset has empty interior](nowhere-locally-compact.md). It is also [not compact](compact.md),
[not countable](countable.md), [not a d-space](d-space.md), [not $T_D$](t-d.md),
[not a Scott topology](scott.md) and [not Baire](baire.md).
