---
name: 'The $\alpha$-properties of the uniform-height cone'
kind: transfer
operator: uniform-cone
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
lean: TopologyByExample.Alpha.uniform_cone_iff
lean_proof: >-
  ⟨(TopologyByExample.Alpha.uniform_cone_iff (k := .one)).mpr,
   (TopologyByExample.Alpha.uniform_cone_iff (k := .one)).mp,
   (TopologyByExample.Alpha.uniform_cone_iff (k := .half)).mp,
   (TopologyByExample.Alpha.uniform_cone_iff (k := .two)).mpr,
   (TopologyByExample.Alpha.uniform_cone_iff (k := .two)).mp,
   (TopologyByExample.Alpha.uniform_cone_iff (k := .three)).mpr,
   (TopologyByExample.Alpha.uniform_cone_iff (k := .three)).mp,
   (TopologyByExample.Alpha.uniform_cone_iff (k := .four)).mpr,
   (TopologyByExample.Alpha.uniform_cone_iff (k := .four)).mp⟩
---
## Statement

For $k=1,2,3,4$, the [uniform-height cone](../operators/uniform-cone.md)
over $X$ has $\alpha_k$ if and only if $X$ does. It has
[$\alpha_{1.5}$](../properties/alpha-1-5.md) if and only if $X$
has [$\alpha_1$](../properties/alpha-1.md).

## Proof

The height space $(0,1]$ is first countable and admits a sequence of
distinct points converging to $1$. Apply the
[cylinder criterion](alpha-cylinder-criterion.md) off the apex. The
strips of height less than $1/n$ together with the apex, for $n\ge1$,
form a countable neighbourhood base there. Thus
[adjoining the apex preserves all five properties](alpha-open-countable.md).
$\blacksquare$
