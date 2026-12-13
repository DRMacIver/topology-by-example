/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.Solutions.Sweep30APointwise
public import TopologyByExample.Spaces.AppertSpace

/-!
# TBE-OP-5519: Appert space has a compact-open topological homeomorphism group

Every compact subset of Appert space is finite (`Appert.anticompactSpace`). Its special point `0`
is the unique non-isolated point, so every autohomeomorphism fixes `0`, while every other point is
isolated. Hence every point-evaluation fibre `{h | h x = h₀ x}` is open in the compact-open
topology (being `univ` for `x = 0` and `[{x}, {h₀ x}]` otherwise), so the pointwise criterion
applies. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5519

open TopologyByExample TopologyByExample.OpenProblems Set
open TopologyByExample.OpenProblems.Solutions.Sweep30APointwise

private theorem fixes_point (h : Appert ≃ₜ Appert) : h Appert.point = Appert.point := by
  by_contra hne
  apply Appert.not_isOpen_singleton_point
  have heq : ({Appert.point} : Set Appert) = h ⁻¹' {h Appert.point} := by
    ext z
    simp [h.injective.eq_iff]
  rw [heq]
  exact (Appert.isOpen_singleton_of_ne hne).preimage h.continuous

/-- TBE-OP-5519: Appert space has a compact-open topological homeomorphism group. -/
theorem proved : FrontierMined.PartialMatchAppertSpaceHasCompactOpenHomeoGroup := by
  refine compactOpenHomeoGroup_of_anticompact_pointwise
    (fun K hK ↦ Appert.anticompactSpace.finite_of_isCompact K hK) fun h₀ x ↦ ?_
  let _ : TopologicalSpace (Appert ≃ₜ Appert) := compactOpenHomeoTopology Appert
  by_cases hx : x = Appert.point
  · subst hx
    have heq : {h : Appert ≃ₜ Appert | h Appert.point = h₀ Appert.point} = univ := by
      ext h
      simp [fixes_point]
    rw [heq]
    exact isOpen_univ
  · have hne : h₀ x ≠ Appert.point := fun h ↦ hx (h₀.injective (h.trans (fixes_point h₀).symm))
    have heq : {h : Appert ≃ₜ Appert | h x = h₀ x} =
        Homeomorph.toContinuousMap ⁻¹'
          {f : C(Appert, Appert) | MapsTo f {x} {h₀ x}} := by
      ext h
      simp [MapsTo]
    rw [heq]
    exact (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton
      (Appert.isOpen_singleton_of_ne hne)).preimage continuous_induced_dom

end TopologyByExample.OpenProblems.Solutions.TbeOp5519
