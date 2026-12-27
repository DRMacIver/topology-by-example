---
name: 'Weak Volterra in the α-topology'
kind: transfer
operator: nowhere-dense-refinement
clauses:
  - [~result.weakly-volterra, ~arg1.resolvable, arg1.second-category]
  - [~arg1.second-category, result.weakly-volterra]
  - [arg1.resolvable, result.weakly-volterra]
status: lean
lean: TopologyByExample.NowhereDenseRefinement.weaklyVolterra_iff
lean_proof: >-
  ⟨fun h k ↦ (TopologyByExample.NowhereDenseRefinement.weaklyVolterra_iff.mp h).resolve_right
    (not_not.mpr k),
  fun h ↦ TopologyByExample.NowhereDenseRefinement.weaklyVolterra_iff.mpr (.inl h),
  or_iff_not_imp_left.mpr fun h ↦
    TopologyByExample.NowhereDenseRefinement.weaklyVolterra_iff.mpr (.inr h)⟩
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
$X^\alpha$ is [weakly Volterra](../properties/weakly-volterra.md) if and only if
$X$ is of [second category](../properties/second-category.md) or
[irresolvable](../properties/resolvable.md).

## Proof

The refinement is [nodec](nowhere-dense-refinement-nodec.md).
The [criterion in nodec spaces](nodec-weakly-volterra-criterion.md)
applies, and [second category](nowhere-dense-refinement-second-category.md)
and [resolvability](nowhere-dense-refinement-resolvable.md) are unchanged. $\blacksquare$
