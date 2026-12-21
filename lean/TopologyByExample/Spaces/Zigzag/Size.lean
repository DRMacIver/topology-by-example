/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Zigzag.Base
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Analysis.Real.Cardinality

/-!
# Size and Lindelöfness of the two-sided zigzag

Each fibre is compact and has size at most the continuum. There are
countably many copies at vertex and edge levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.Zigzag

/-- The countably many compact vertex and edge copies give a Lindelöf cover. -/
theorem lindelof : LindelofSpace Space := by
  have : CompactSpace Fibre := TwoPoleExtension.compact
  let U (i : ℤ) : Set Space := range (v i) ∪ range (e i)
  have h : ⋃ i, U i = Set.univ := by
    apply eq_univ_of_forall
    rintro (⟨i, x⟩ | ⟨i, x⟩)
    · exact mem_iUnion.mpr ⟨i, Or.inl (mem_range_self x)⟩
    · exact mem_iUnion.mpr ⟨i, Or.inr (mem_range_self x)⟩
  rw [← isLindelof_univ_iff, ← h]
  refine isLindelof_iUnion (fun i ↦ ?_)
  exact ((isCompact_range (continuous_v dyadic i)).union
    (isCompact_range (continuous_e dyadic i))).isLindelof

private theorem size_poles {X : Type} (h : #X ≤ 𝔠) : #(TwoPoleExtension X) ≤ 𝔠 := by
  let f : X ⊕ Bool → TwoPoleExtension X := Sum.elim .base .pole
  have hf : Function.Surjective f := by
    rintro (x | b)
    · exact ⟨.inl x, rfl⟩
    · exact ⟨.inr b, rfl⟩
  refine (mk_le_of_surjective hf).trans ?_
  rw [mk_sum, lift_id, lift_id]
  exact (add_le_add h (mk_le_aleph0.trans aleph0_le_continuum)).trans_eq continuum_add_self

/-- Two pairs of poles and countably many copies preserve the continuum upper bound. -/
theorem size : #Space ≤ 𝔠 := by
  have hc : #Circle ≤ 𝔠 := by
    calc #Circle ≤ #ℂ := mk_subtype_le _
      _ = #(ℝ × ℝ) := mk_congr Complex.equivRealProd
      _ = 𝔠 := by rw [mk_prod, mk_real, lift_id, continuum_mul_self]
  have hf : #Fibre ≤ 𝔠 := size_poles (size_poles hc)
  let f : (ℤ ⊕ ℤ) × Fibre → Space := fun p ↦ Sum.elim v e p.1 p.2
  have hs : Function.Surjective f := by
    rintro (⟨i, x⟩ | ⟨i, x⟩)
    · exact ⟨(.inl i, x), rfl⟩
    · exact ⟨(.inr i, x), rfl⟩
  refine (mk_le_of_surjective hs).trans ?_
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' (mk_le_aleph0.trans aleph0_le_continuum) hf).trans_eq continuum_mul_self

end TopologyByExample.Zigzag
