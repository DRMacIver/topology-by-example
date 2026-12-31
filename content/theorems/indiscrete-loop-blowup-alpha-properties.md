---
name: 'The indiscrete loop blow-up preserves and reflects the five $\alpha$-properties'
kind: transfer
operator: indiscrete-loop-blowup
clauses:
  - [~arg1.has-closed-point, ~arg1.alpha-1, result.alpha-1]
  - [~arg1.has-closed-point, ~result.alpha-1, arg1.alpha-1]
  - [~arg1.has-closed-point, ~arg1.alpha-1-5, result.alpha-1-5]
  - [~arg1.has-closed-point, ~result.alpha-1-5, arg1.alpha-1-5]
  - [~arg1.has-closed-point, ~arg1.alpha-2, result.alpha-2]
  - [~arg1.has-closed-point, ~result.alpha-2, arg1.alpha-2]
  - [~arg1.has-closed-point, ~arg1.alpha-3, result.alpha-3]
  - [~arg1.has-closed-point, ~result.alpha-3, arg1.alpha-3]
  - [~arg1.has-closed-point, ~arg1.alpha-4, result.alpha-4]
  - [~arg1.has-closed-point, ~result.alpha-4, arg1.alpha-4]
status: lean
lean: TopologyByExample.Alpha.loop_iff
lean_proof: >-
  ⟨fun hx ↦ (TopologyByExample.Alpha.loop_iff (hx := hx) (k := .one)).mpr,
   fun hx ↦ (TopologyByExample.Alpha.loop_iff (hx := hx) (k := .one)).mp,
   fun hx ↦ (TopologyByExample.Alpha.loop_iff (hx := hx) (k := .half)).mpr,
   fun hx ↦ (TopologyByExample.Alpha.loop_iff (hx := hx) (k := .half)).mp,
   fun hx ↦ (TopologyByExample.Alpha.loop_iff (hx := hx) (k := .two)).mpr,
   fun hx ↦ (TopologyByExample.Alpha.loop_iff (hx := hx) (k := .two)).mp,
   fun hx ↦ (TopologyByExample.Alpha.loop_iff (hx := hx) (k := .three)).mpr,
   fun hx ↦ (TopologyByExample.Alpha.loop_iff (hx := hx) (k := .three)).mp,
   fun hx ↦ (TopologyByExample.Alpha.loop_iff (hx := hx) (k := .four)).mpr,
   fun hx ↦ (TopologyByExample.Alpha.loop_iff (hx := hx) (k := .four)).mp⟩
---
## Statement

Suppose $X$ has a [closed point](../properties/has-closed-point.md).
Each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md), [$\alpha_3$](../properties/alpha-3.md)
and [$\alpha_4$](../properties/alpha-4.md) holds in the [indiscrete loop blow-up](../operators/indiscrete-loop-blowup.md)
of $X$ if and only if it holds in $X$.

## Proof

First form a wedge with the circle, which has
[$\alpha_1$ by first countability](first-countable-implies-alpha-1.md)
and hence all five properties. Since the identified points are
closed, the wedge has each property exactly when $X$ does, by the
closed-point wedge theorems for [$\alpha_1$](wedge-alpha-1.md),
[$\alpha_{1.5}$](wedge-alpha-1-5.md), [$\alpha_2$](wedge-alpha-2.md),
[$\alpha_3$](wedge-alpha-3.md) and [$\alpha_4$](wedge-alpha-4.md).

Duplicating the antipode leaves the Kolmogorov quotient unchanged
up to homeomorphism, since both copies belong to exactly the same
open sets. This preserves and reflects
[$\alpha_1$](kolmogorov-quotient-alpha-1.md),
[$\alpha_2$](kolmogorov-quotient-alpha-2.md),
[$\alpha_3$](kolmogorov-quotient-alpha-3.md) and
[$\alpha_4$](kolmogorov-quotient-alpha-4.md).
For $\alpha_{1.5}$ use [preservation by adjoining a copy of one
point](alpha-1-5-finite-copies.md) and
[heredity](alpha-properties-hereditary.md) for the reverse implication.
$\blacksquare$
