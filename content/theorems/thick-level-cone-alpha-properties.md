---
name: 'The $\alpha$-properties of the thick level cone'
kind: transfer
operator: thick-level-cone
clauses:
  - [~arg1.alpha-1, result.alpha-1]
  - [~result.alpha-1, arg1.alpha-1]
  - [~result.alpha-1-5, arg1.alpha-1]
  - [~arg1.alpha-2, result.alpha-2]
  - [~result.alpha-2, arg1.alpha-2]
  - [~arg1.alpha-3, result.alpha-3]
  - [~result.alpha-3, arg1.alpha-3]
  - [~arg1.alpha-4, result.alpha-4]
  - [~result.alpha-4, arg1.alpha-4]
status: lean
lean: TopologyByExample.Alpha.level_cone_iff
lean_proof: >-
  ⟨(TopologyByExample.Alpha.level_cone_iff (Y := TopologyByExample.ThickLevels) (k := .one)).mpr,
   (TopologyByExample.Alpha.level_cone_iff (Y := TopologyByExample.ThickLevels) (k := .one)).mp,
   (TopologyByExample.Alpha.level_cone_iff (Y := TopologyByExample.ThickLevels) (k := .half)).mp,
   (TopologyByExample.Alpha.level_cone_iff (Y := TopologyByExample.ThickLevels) (k := .two)).mpr,
   (TopologyByExample.Alpha.level_cone_iff (Y := TopologyByExample.ThickLevels) (k := .two)).mp,
   (TopologyByExample.Alpha.level_cone_iff (Y := TopologyByExample.ThickLevels) (k := .three)).mpr,
   (TopologyByExample.Alpha.level_cone_iff (Y := TopologyByExample.ThickLevels) (k := .three)).mp,
   (TopologyByExample.Alpha.level_cone_iff (Y := TopologyByExample.ThickLevels) (k := .four)).mpr,
   (TopologyByExample.Alpha.level_cone_iff (Y := TopologyByExample.ThickLevels) (k := .four)).mp⟩
---
## Statement

Each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_2$](../properties/alpha-2.md), [$\alpha_3$](../properties/alpha-3.md)
and [$\alpha_4$](../properties/alpha-4.md)
holds in the [thick level cone](../operators/thick-level-cone.md)
over $X$ if and only if it holds in $X$. The cone has
[$\alpha_{1.5}$](../properties/alpha-1-5.md) if and only if $X$
has $\alpha_1$.

## Proof

The height space is first countable since the requirements on initial
segments are indexed by the natural numbers. It is $T_1$ since the
topology refines pointwise convergence. A point at level $1$ lies in
the closure of level $2$, so there is a sequence of distinct points
of level $2$ converging to it. Apply the
[cylinder criterion](alpha-cylinder-criterion.md) to the open cylinder.
The even level cutoffs give a countable neighbourhood base at the apex,
so [adjoining it preserves all five properties](alpha-open-countable.md).
$\blacksquare$
