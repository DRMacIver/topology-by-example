/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceAdapted
public import TopologyByExample.Spaces.MooreTraceWeight
public import TopologyByExample.Cardinals.Basic

/-!
# A simultaneous extension at weight at most ℵ₁

Choose a suitable base and a finite-pattern representation. No infinite
weight bound is lost in passing to the extension.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces

open Set Cardinal TopologicalSpace Cardinals

variable {X : Type} [TopologicalSpace X]

theorem Data.weight (M : Data X) : Cardinals.weight M.Space = Cardinals.weight X := by
  have h {κ : Cardinal} (hk : ℵ₀ ≤ κ) :
      Cardinals.weight M.Space ≤ κ ↔ Cardinals.weight X ≤ κ := by
    rw [weight_le_iff hk, weight_le_iff hk, M.weight_iff hk]
  exact ((h (aleph0_le_weight X)).mpr le_rfl).antisymm
    ((h (aleph0_le_weight M.Space)).mp le_rfl)

variable [Nonempty X] (h : weight X ≤ ℵ₁)

theorem choose_standard (hw : weight X ≤ ℵ₁) :
    ∃ M : Data X, #M.base ≤ ℵ₁ ∧
      Represents (fun i : M.base ↦ i.val) M.trace univ ∧
      (CompactSpace X → CompactSpace M.Space) ∧
      (ZeroDimensionalSpace X → ZeroDimensionalSpace M.Space) ∧
      (CompletelyRegularSpace X → CompletelyRegularSpace M.Space) ∧
      (QuasiDevelopable X → QuasiDevelopable M.Space) := by
  obtain ⟨B, hb, hs⟩ := (weight_le_iff aleph0_lt_aleph_one.le).mp hw
  exact adapted hb hs

/-- A choice of extension simultaneously preserving the properties above. -/
def standard : Data X := (choose_standard h).choose

theorem standard_patterns :
    Represents (fun i : (standard h).base ↦ i.val) (standard h).trace univ :=
  (choose_standard h).choose_spec.2.1

theorem standard_compact [CompactSpace X] : CompactSpace (standard h).Space :=
  (choose_standard h).choose_spec.2.2.1 inferInstance

theorem standard_zero [ZeroDimensionalSpace X] : ZeroDimensionalSpace (standard h).Space :=
  (choose_standard h).choose_spec.2.2.2.1 inferInstance

theorem standard_completely_regular [CompletelyRegularSpace X] :
    CompletelyRegularSpace (standard h).Space :=
  (choose_standard h).choose_spec.2.2.2.2.1 inferInstance

theorem standard_quasi (hq : QuasiDevelopable X) :
    QuasiDevelopable (standard h).Space :=
  (choose_standard h).choose_spec.2.2.2.2.2 hq

end TopologyByExample.MooreTraces
