---
name: 'The $\alpha$-properties of the uniform cone with lexicographic height'
kind: transfer
operator: pathless-cone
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
lean: TopologyByExample.Alpha.pathless_cone_iff
lean_proof: >-
  ⟨(TopologyByExample.Alpha.pathless_cone_iff (k := .one)).mpr,
   (TopologyByExample.Alpha.pathless_cone_iff (k := .one)).mp,
   (TopologyByExample.Alpha.pathless_cone_iff (k := .half)).mp,
   (TopologyByExample.Alpha.pathless_cone_iff (k := .two)).mpr,
   (TopologyByExample.Alpha.pathless_cone_iff (k := .two)).mp,
   (TopologyByExample.Alpha.pathless_cone_iff (k := .three)).mpr,
   (TopologyByExample.Alpha.pathless_cone_iff (k := .three)).mp,
   (TopologyByExample.Alpha.pathless_cone_iff (k := .four)).mpr,
   (TopologyByExample.Alpha.pathless_cone_iff (k := .four)).mp⟩
---
## Statement

Each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_2$](../properties/alpha-2.md), [$\alpha_3$](../properties/alpha-3.md)
and [$\alpha_4$](../properties/alpha-4.md)
holds in the [uniform cone with lexicographic height](../operators/pathless-cone.md)
over $X$ if and only if it holds in $X$. The cone has
[$\alpha_{1.5}$](../properties/alpha-1-5.md) if and only if $X$
has $\alpha_1$.

## Proof

The lexicographic Hilbert cube is
[first countable](../spaces/lexicographic-hilbert-cube/first-countable.md)
and densely ordered. There is a strictly increasing sequence above
its minimum converging to its maximum. Apply the
[cylinder criterion](alpha-cylinder-criterion.md) off the apex. A
countable neighbourhood base at the minimum supplies a countable
family of initial strips forming a neighbourhood base at the apex.
Thus [adjoining the apex preserves all five properties](alpha-open-countable.md).
$\blacksquare$
