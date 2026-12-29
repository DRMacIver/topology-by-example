/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DenseLevels.Levels
import TopologyByExample.Spaces.SparseTwin012
import Mathlib.Analysis.Real.Cardinality
import Mathlib.SetTheory.Cardinal.Regular

/-!
# Almost continuum resolvability under CH

Under CH a cofinal set of least possible order type has either countably many
elements or at least continuum many. In the first case code reals by branches
through the binary tree. In the second case partition the cofinal set into
continuum many sets of the same cardinality. These yield the cofinal families
used for the discrete levels of a monotonically normal space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.DenseLevels

open RecentProgress3Part2 Wallace

private theorem family (hCH : continuum.{0} = aleph 1) (A : Type) (ha : ℵ₀ ≤ #A) :
    ∃ B : ℝ → Set A, (∀ r, #A ≤ #(B r)) ∧ ∀ r s, r ≠ s → (B r ∩ B s).Finite := by
  rcases ha.eq_or_lt with h | h
  · obtain ⟨f⟩ : Nonempty (ℕ ≃ A) := Cardinal.eq.mp (mk_nat.trans h)
    obtain ⟨e⟩ : Nonempty (ℝ ≃ (ℕ → Bool)) := Cardinal.eq.mp (by
      rw [mk_real, mk_arrow, mk_bool, mk_nat]
      simp only [lift_id, two_power_aleph0])
    refine ⟨fun r ↦ f '' binaryBranchOnNat (e r), fun r ↦ ?_, fun r s hrs ↦ ?_⟩
    · rw [mk_image_eq f.injective, ← h]
      have : Infinite (binaryBranchOnNat (e r)) := (binaryBranchOnNat_infinite _).to_subtype
      exact aleph0_le_mk _
    · rw [← Set.image_inter f.injective]
      exact (binaryBranchOnNat_inter_finite (e.injective.ne hrs)).image _
  · have hle : #(ℝ × A) ≤ #A := by
      rw [mk_prod, mk_real, hCH, lift_id, lift_id]
      exact (mul_le_mul_left (aleph_one_le_iff.mpr h) _).trans_eq (mul_eq_self ha)
    obtain ⟨e⟩ : Nonempty (ℝ × A ↪ A) := hle
    refine ⟨fun r ↦ range (fun a ↦ e (r, a)), fun r ↦ ?_, fun r s hrs ↦ ?_⟩
    · exact (mk_range_eq _ (fun a b he ↦ congrArg Prod.snd (e.injective he))).symm.le
    · refine Set.finite_empty.subset ?_
      rintro x ⟨⟨a, rfl⟩, b, he⟩
      exact (hrs (congrArg Prod.fst (e.injective he.symm))).elim

/-- Under CH every crowded monotonically normal space admits continuum many
dense sets whose pairwise intersections are nowhere dense. This is the CH case
of Theorem 2.5 of Juhász, Soukup and Szentmiklóssy, *Resolvability and monotone
normality* (2008). -/
public theorem op1846 (hCH : continuum.{0} = aleph 1) :
    JuhaszSoukupSzentmiklossyMonotonicallyNormalAlmostContinuumResolvable := by
  apply of_cofinal
  intro J _ _ _ _
  obtain ⟨S, hs, ht⟩ := Ordinal.exists_ord_cof_eq J
  have he : #S = Order.cof J := by
    simpa using congrArg Ordinal.card ht
  have hi : ℵ₀ ≤ #S := (Order.aleph0_le_cof).trans_eq he.symm
  obtain ⟨B, hb, hf⟩ := family hCH S hi
  refine ⟨fun r ↦ Subtype.val '' B r, fun r ↦ hs.trans ?_, fun r s hrs ↦ ?_⟩
  · by_contra hn
    obtain ⟨x, hx⟩ := BddAbove.of_not_isCofinal hn
    have hlt := mk_Iic_lt x (by rw [he, ht]) hi
    exact hlt.not_ge ((hb r).trans (mk_le_mk_of_subset hx))
  · rw [← Set.image_inter Subtype.val_injective]
    exact ((hf r s hrs).image _).bddAbove

end TopologyByExample.OpenProblems.Resolved.DenseLevels
