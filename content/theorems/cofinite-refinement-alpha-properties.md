---
name: The $\alpha$-properties of the cofinite refinement
kind: transfer
operator: cofinite-refinement
clauses:
  - [~arg1.alpha-1, result.alpha-1]
  - [~result.alpha-1, arg1.alpha-1]
  - [~arg1.alpha-1-5, result.alpha-1-5]
  - [~result.alpha-1-5, arg1.alpha-1-5]
  - [~arg1.alpha-2, result.alpha-2]
  - [~result.alpha-2, arg1.alpha-2]
  - [~arg1.alpha-3, result.alpha-3]
  - [~result.alpha-3, arg1.alpha-3]
  - [~arg1.alpha-4, result.alpha-4]
  - [~result.alpha-4, arg1.alpha-4]
status: lean
lean: TopologyByExample.CofiniteRefinement.alpha_iff
lean_proof: >-
  ⟨(TopologyByExample.CofiniteRefinement.alpha_iff (k := .one)).mpr,
  (TopologyByExample.CofiniteRefinement.alpha_iff (k := .one)).mp,
  (TopologyByExample.CofiniteRefinement.alpha_iff (k := .half)).mpr,
  (TopologyByExample.CofiniteRefinement.alpha_iff (k := .half)).mp,
  (TopologyByExample.CofiniteRefinement.alpha_iff (k := .two)).mpr,
  (TopologyByExample.CofiniteRefinement.alpha_iff (k := .two)).mp,
  (TopologyByExample.CofiniteRefinement.alpha_iff (k := .three)).mpr,
  (TopologyByExample.CofiniteRefinement.alpha_iff (k := .three)).mp,
  (TopologyByExample.CofiniteRefinement.alpha_iff (k := .four)).mpr,
  (TopologyByExample.CofiniteRefinement.alpha_iff (k := .four)).mp⟩
---
## Statement

A space and its [cofinite refinement](../operators/cofinite-refinement.md)
agree on each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md)
and [$\alpha_4$](../properties/alpha-4.md).

## Proof

A set $A$ converges to $x$ when $A\setminus U$ is finite for
every neighbourhood $U$ of $x$. If this holds, then for each
basic neighbourhood $U\setminus F$ in the refinement,
$A\setminus(U\setminus F)$ is still finite, being contained
in $(A\setminus U)\cup F$. Conversely every original neighbourhood
remains a neighbourhood. Thus both topologies give exactly the
same converging sets at every point. All five conditions depend
only on these sets and their intersections and differences. $\blacksquare$
