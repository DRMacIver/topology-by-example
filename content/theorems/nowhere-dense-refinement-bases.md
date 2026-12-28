---
name: Bases for the nowhere dense refinement of a σ-discrete space
kind: transfer
operator: nowhere-dense-refinement
clauses:
  - [~arg1.sigma-discrete, ~arg1.dense-isolated-points, ~arg1.sigma-discrete-base, result.sigma-discrete-base]
  - [~arg1.sigma-discrete, ~arg1.dense-isolated-points, ~arg1.sigma-locally-finite-base, result.sigma-locally-finite-base]
  - [~arg1.sigma-discrete, ~arg1.dense-isolated-points, ~arg1.sigma-locally-countable-base, result.sigma-locally-countable-base]
  - [~arg1.sigma-discrete, ~arg1.dense-isolated-points, ~arg1.sigma-disjoint-base, result.sigma-disjoint-base]
  - [~arg1.sigma-discrete, ~arg1.dense-isolated-points, ~arg1.sigma-point-finite-base, result.sigma-point-finite-base]
status: lean
lean: TopologyByExample.NowhereDenseRefinement.basisLayers
lean_proof: >-
  ⟨fun h i b ↦ @TopologyByExample.NowhereDenseRefinement.sigmaDiscreteBase _ _ h i b,
   fun h i b ↦ @TopologyByExample.NowhereDenseRefinement.sigmaLocallyFiniteBase _ _ h i b,
   fun h i b ↦ @TopologyByExample.NowhereDenseRefinement.sigmaLocallyCountableBase _ _ h i b,
   fun h i b ↦ @TopologyByExample.NowhereDenseRefinement.sigmaDisjointBase _ _ h i b,
   fun h i b ↦ @TopologyByExample.NowhereDenseRefinement.sigmaPointFiniteBase _ _ h i b⟩
---
## Statement

Let $X$ be [σ-discrete](../properties/sigma-discrete.md) with
[dense isolated points](../properties/dense-isolated-points.md).
If $X$ has a [σ-discrete](../properties/sigma-discrete-base.md),
[σ-locally finite](../properties/sigma-locally-finite-base.md),
[σ-locally countable](../properties/sigma-locally-countable-base.md),
[σ-disjoint](../properties/sigma-disjoint-base.md) or
[σ-point-finite](../properties/sigma-point-finite-base.md) base,
its [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
has a base of the same kind.

## Proof

Write $X=\bigcup_n D_n$ with each $D_n$ discrete, let $I$ be
the set of isolated points and write $\bigcup_m\mathcal B_m$
for the given base. For each pair $m,n$ form the family
$$
\{B\cap(I\cup D_n): B\in\mathcal B_m\}.
$$
These sets are open in the refinement, since the complement of
$I$ is closed and nowhere dense. Shrinking each member of a family
preserves each of the five bounds on that family. In particular,
the original neighbourhoods witnessing a local bound still work.

To see that the new families form a base, take $x\in U\setminus E$
with $U$ open in $X$ and $E$ nowhere dense. Choose $n$ with
$x\in D_n$ and a basic neighbourhood $B\subseteq U$ of $x$ meeting
$D_n$ only at $x$. Since $E$ misses all isolated points,
$B\cap(I\cup D_n)$ contains $x$ and lies in $U\setminus E$.
$\blacksquare$
