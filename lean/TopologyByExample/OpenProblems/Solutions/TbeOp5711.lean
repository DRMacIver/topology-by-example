/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.Spaces.RealLayeredSpace

/-!
# TBE-OP-5711: the real layered space has an abelian homeomorphism group

The real layered space has integer levels, each an ordered copy of `ℝ`, with the topology of
upper sets of a partial order. The maps `(n, t) ↦ (n + m, t + s)` preserve the order, so they are
homeomorphisms; they act transitively, and they commute with one another. The space is uniquely
homogeneous: a homeomorphism is determined by the image of one point. Hence every homeomorphism
is one of these shifts, and any two homeomorphisms commute. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5711

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.Spaces.RealLayeredSpace

/-- The shift `(n, t) ↦ (n + m, t + s)` of the real layered space. -/
def shiftF (m : ℤ) (s : ℝ) (x : X) : X := ⟨x.n + m, x.r + s⟩

/-- The shifts preserve the order. -/
theorem shiftF_mono (m : ℤ) (s : ℝ) : Monotone (shiftF m s) := by
  intro x y h
  rcases h with ⟨hn, hr⟩ | ⟨hn, hr⟩
  · exact Or.inl ⟨by simp [shiftF, hn], by dsimp [shiftF]; linarith⟩
  · refine Or.inr ⟨by dsimp [shiftF]; omega, ?_⟩
    dsimp [shiftF]
    rw [show y.n + m - (x.n + m) = y.n - x.n by omega]
    linarith

/-- Monotone self-maps of the real layered space are continuous. -/
theorem continuous_of_monotone {f : X → X} (hf : Monotone f) : Continuous f :=
  continuous_def.mpr fun _ hu ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
    ((Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu).preimage hf)

/-- The shift `(n, t) ↦ (n + m, t + s)` as a homeomorphism of the real layered space. -/
def shift (m : ℤ) (s : ℝ) : X ≃ₜ X where
  toFun := shiftF m s
  invFun := shiftF (-m) (-s)
  left_inv x := by cases x; simp [shiftF]
  right_inv x := by cases x; simp [shiftF]
  continuous_toFun := continuous_of_monotone (shiftF_mono _ _)
  continuous_invFun := continuous_of_monotone (shiftF_mono _ _)

/-- The value of a shift at a point. -/
theorem shift_apply (m : ℤ) (s : ℝ) (x : X) : shift m s x = ⟨x.n + m, x.r + s⟩ := rfl

/-- Every homeomorphism of the real layered space is a shift. -/
theorem eq_shift (f : X ≃ₜ X) : f = shift (f ⟨0, 0⟩).n (f ⟨0, 0⟩).r := by
  obtain ⟨h, -, hu⟩ := unique.out ⟨0, 0⟩ (f ⟨0, 0⟩)
  have h2 : shift (f ⟨0, 0⟩).n (f ⟨0, 0⟩).r ⟨0, 0⟩ = f ⟨0, 0⟩ := by
    simp only [shift_apply, zero_add]
  exact (hu f rfl).trans (hu _ h2).symm

/-- TBE-OP-5711 holds: the real layered space has an abelian homeomorphism group. -/
theorem proved : FrontierMined.PartialMatchRealLayeredSpaceHasAbelianHomeomorphismGroup := by
  refine ⟨fun f g ↦ ?_⟩
  rw [eq_shift f, eq_shift g]
  ext x
  simp only [Homeomorph.trans_apply, shift_apply]
  congr 1 <;> ring

end TopologyByExample.OpenProblems.Solutions.TbeOp5711
