/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Axis.Punctiform
public import TopologyByExample.Theorems.OrdinalCardinalities
public import Mathlib.Topology.ContinuousMap.Basic
import TopologyByExample.Theorems.SparseTwin022
import Mathlib.Tactic.NormNum

/-!
# Enumerating tests for continuous maps of midpoint axes

All axes obtained by deleting sites from one master axis are
continuous images of it. We need only enumerate real-valued maps
on the master axis, and it is separable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Axis

open Midpoint

namespace Selection

open Cardinal

/-- An open patch inside the axis, in the ordinary topology. -/
abbrev Patch := {U : Set ℝ // U ⊆ Ioo (-1 : ℝ) 1 ∧ IsOpen U ∧ U.Nonempty}

/-- The three real labels specify two indices for varying the space,
and a third to repeat each test uncountably often. -/
abbrev Test (L : Set ℝ) := C(Points L, ℝ) × Patch × ℝ × ℝ × ℝ

theorem master (ch : continuum.{0} = aleph 1) :
    ∃ L : Set ℝ, Thin L ∧ Throughout L := by
  exact place (SetTheory.existsLuzinSet_of_ch ch) isOpen_Ioo
    (closure_minimal Ioo_subset_Icc_self isClosed_Icc)

variable {L : Set ℝ}

private theorem card (h : Thin L) : #(Test L) ≤ 𝔠 := by
  classical
  have : SeparableSpace (Points L) := h.hereditarilySeparable.out _
  obtain ⟨B, hb, -, hB⟩ := exists_countable_basis ℝ
  have := hb.to_subtype
  let code (U : Patch) (b : B) : ℝ := if b.val ⊆ U.val then 1 else 0
  have hi : Injective code := by
    intro U V he
    refine Subtype.ext (hB.eq_of_forall_subset_iff U.property.2.1 V.property.2.1 ?_)
    intro W hw
    have h' := congrFun he ⟨W, hw⟩
    change (if W ⊆ U.val then (1 : ℝ) else 0) = (if W ⊆ V.val then 1 else 0) at h'
    constructor
    · intro hu
      by_contra hv
      simp [hu, hv] at h'
    intro hv
    by_contra hu
    simp [hu, hv] at h'
  let pack (r : Test L) := (r.1 ∘ denseSeq _, code r.2.1, r.2.2)
  have hj : Injective pack := by
    rintro ⟨f, U, a⟩ ⟨g, V, b⟩ he
    have hc := (denseRange_denseSeq (Points L)).equalizer f.continuous g.continuous
      (congrArg Prod.fst he)
    have he' := congrArg Prod.snd he
    have hab := congrArg Prod.snd he'
    exact Prod.ext (ContinuousMap.ext (congrFun hc)) (Prod.ext
      (hi (congrArg Prod.fst he')) hab)
  exact (Cardinal.mk_le_of_injective hj).trans cardinal_mk_le_continuum_of_secondCountable_t0

/-- Under CH there are only ℵ₁ tests. -/
theorem enumerate (ch : continuum.{0} = aleph 1) (h : Thin L) :
    ∃ F : OmegaOne → Test L, Surjective F := by
  have : Nonempty (Test L) := ⟨0, ⟨_, Subset.rfl, isOpen_Ioo,
    nonempty_Ioo.mpr (by norm_num)⟩, 0, 0, 0⟩
  have hc : #(Test L) ≤ #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne, ← ch]
    exact card h
  obtain ⟨e⟩ := hc
  exact ⟨invFun e, (leftInverse_invFun e.injective).surjective⟩

end Selection

end Axis

end TopologyByExample.LuzinResolution
