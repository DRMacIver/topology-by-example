/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FilteredBase.PerfectBase
import TopologyByExample.Spaces.LadderSystemCountableCharts
import Mathlib.Tactic

/-!
# Point-countability along finite chains

The images of a point-countable basis form a basis under an open
quotient map. In a T₁ space every compact set meets only countably
many members of the basis, so compact fibres suffice for the image
basis to be point-countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.FilteredBase

open Opit1MobiOrderedCpMauldin

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Pass a point-countable base through a continuous open compact surjection. -/
theorem open_image [T1Space X] {f : X → Y} (hf : IsOpenQuotientMap f)
    (hk : ∀ y, IsCompact (f ⁻¹' {y})) (h : HasPointCountableBase X) :
    HasPointCountableBase Y := by
  obtain ⟨B, hb, hc⟩ := h
  refine ⟨_, hf.isTopologicalBasis hb, fun y ↦ ?_⟩
  refine ((ProfilePerfectBase.countable_meeting hb hc (hk y)).image (Set.image f)).mono ?_
  rintro _ ⟨⟨U, hu, rfl⟩, x, hx, he⟩
  exact ⟨U, ⟨hu, x, he, hx⟩, rfl⟩

/-- Every chain with T₁ intermediate spaces gives a point-countable base. -/
theorem along_chain {P : ∀ A : Type, TopologicalSpace A → Prop}
    (sep : ∀ (A : Type) [t : TopologicalSpace A], P A t → T1Space A)
    (h : InMobi P @AnySpaceClass @AnyFiberClass X) : HasPointCountableBase X := by
  obtain ⟨k, T, t, h₀, _, hs, hm, ⟨e⟩⟩ := h
  have t1 (j : Fin (k + 2)) : T1Space (T j) := by
    by_cases hj : j.val = 0
    · have he : j = 0 := Fin.ext hj
      subst j
      infer_instance
    exact sep _ (hs _ hj)
  have all (n : ℕ) (hn : n < k + 2) : HasPointCountableBase (T ⟨n, hn⟩) := by
    induction n with
    | zero => exact LadderSystems.pointCountable_of_metric (X := T 0)
    | succ n ih =>
      obtain ⟨f, hf, _⟩ := hm ⟨n, Nat.lt_of_succ_lt_succ hn⟩
      exact open_image (f := f) ⟨hf.2.2.1, hf.1, hf.2.1⟩
        (fun y ↦ (hf.2.2.2 y).1) (ih (by omega))
  refine open_image (f := e) ⟨e.surjective, e.continuous, e.isOpenMap⟩ ?_
    (all (k + 1) (by omega))
  intro y
  have h : e ⁻¹' {y} = {e.symm y} := by
    ext
    exact e.toEquiv.eq_symm_apply.symm
  rw [h]
  exact isCompact_singleton

/-- Extract both the separation property and the base for MOBI₁. -/
theorem of_t1 (h : InMobi @IsT1Class @AnySpaceClass @AnyFiberClass X) :
    T1Space X ∧ HasPointCountableBase X := by
  refine ⟨?_, along_chain (P := @IsT1Class) (fun _ _ h ↦ h) h⟩
  obtain ⟨k, T, t, _, _, hs, _, ⟨e⟩⟩ := h
  have : T1Space (T ⟨k + 1, by omega⟩) := hs _ (Nat.succ_ne_zero _)
  exact e.symm.isEmbedding.t1Space

/-- Extract both the separation property and the base for MOBI₂. -/
theorem of_t2 (h : InMobi @IsT2Class @AnySpaceClass @AnyFiberClass X) :
    T2Space X ∧ HasPointCountableBase X := by
  refine ⟨?_, along_chain (P := @IsT2Class) (fun A t h ↦ ?_) h⟩
  · obtain ⟨k, T, t, _, _, hs, _, ⟨e⟩⟩ := h
    have : T2Space (T ⟨k + 1, by omega⟩) := hs _ (Nat.succ_ne_zero _)
    exact e.symm.isEmbedding.t2Space
  have : T2Space A := h
  infer_instance

end TopologyByExample.OpenProblems.Resolved.FilteredBase
