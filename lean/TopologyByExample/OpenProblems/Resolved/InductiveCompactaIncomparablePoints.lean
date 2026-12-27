/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.InductiveCompactaLinkedRecursion
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer010
public import TopologyByExample.OpenProblems.Resolved.SelectiveLimits

/-!
# `2 ^ 𝔠` pairwise Rudin–Keisler incomparable weak P-points

There are `2 ^ 𝔠` free ultrafilters on the natural numbers, none of which is an image of another
one, such that each of them has, for every countable family of other free ultrafilters, a member
which belongs to none of these. If the continuum hypothesis fails, this is the recursion of
`exists_incomparable_family`, with the OK property for `ℵ₁` sets. If it holds, there are `2 ^ 𝔠`
pairwise inequivalent selective ultrafilters. The existence of `2 ^ 𝔠` pairwise incomparable
`ℵ₁`-OK points is credited to P. Simon, *Applications of independent linked families* (1985), which
we have not read, in the introduction of Poliakov and Saveliev, *On embedding of partially ordered
sets in (βω, ≤RK)*, arXiv:2511.19354; the proof here is a separate one.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.IncomparablePoints

open TopologyByExample.LinkedFilters TopologyByExample.UltrafilterProperties

/-- Every countable family of other free ultrafilters omits a common member of `p`. -/
@[expose] def WeakP (p : Ultrafilter ℕ) : Prop :=
  ∀ h : ℕ → Ultrafilter ℕ, (∀ k, (h k : Filter ℕ) ≤ cofinite ∧ h k ≠ p) → ∃ S ∈ p, ∀ k, S ∉ h k

theorem pattern_infinite (p : Pattern LinkedMatrix.Index) :
    (p.realization LinkedMatrix.rowEntry).Infinite := by
  intro hf
  have h1 := LinkedMatrix.row_matrix_independent p (subset_univ _)
  refine h1.ne (inf_principal_eq_bot.2 ?_)
  exact LinkedMatrix.rowFilter_le_cofinite hf.compl_mem_cofinite

/-- The family in the case that the continuum hypothesis fails. -/
theorem exists_family_of_lt (h : (ℵ₁ : Cardinal.{0}) < 𝔠) :
    ∃ u : (Stage → Bool) → Ultrafilter ℕ, (∀ x, (u x : Filter ℕ) ≤ cofinite ∧ WeakP (u x)) ∧
      ∀ x y, x ≠ y → ∀ f : ℕ → ℕ, (u x).map f ≠ u y := by
  have hκ : #OmegaOne < 𝔠 := by simpa [OmegaOne] using h
  have : Uncountable OmegaOne := aleph0_lt_mk_iff.1 (by simp [OmegaOne])
  obtain ⟨u, hfree, hOK, hinc⟩ := exists_incomparable_family (κ := OmegaOne)
    LinkedMatrix.cardinal_index (fun x y _ _ h ↦ LinkedMatrix.rowEntry_mono x y h)
    LinkedMatrix.row_finite_excess_intersection pattern_infinite hκ
  let e : LinkedMatrix.Ground ≃ ℕ := Classical.choice (Cardinal.eq.mp
    ((Cardinal.mk_eq_aleph0 LinkedMatrix.Ground).trans Cardinal.mk_nat.symm))
  refine ⟨fun x ↦ (u x).map e, fun x ↦ ⟨fun s hs ↦ hfree x ?_, fun g hg ↦ ?_⟩,
    fun x y hxy f hf ↦ hinc x y hxy (e.symm ∘ f ∘ e) ?_⟩
  · exact mem_cofinite.2 (by
      simpa only [preimage_compl] using (mem_cofinite.1 hs).preimage e.injective.injOn)
  · exact OpenProblems.Solutions.TbeOp0276.IsOKUltrafilter.exists_mem_not_mem
      ((hOK x).map_equiv e) g hg
  · have h1 : (u x).map (e.symm ∘ f ∘ e) = (((u x).map e).map f).map e.symm := by
      simp only [Ultrafilter.map_map]
    rw [h1, hf, Ultrafilter.map_map, Equiv.symm_comp_self]
    exact Ultrafilter.map_id _

/-- The family in the case that the continuum hypothesis holds. -/
theorem exists_family_of_eq (h : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ∃ u : (Stage → Bool) → Ultrafilter ℕ, (∀ x, (u x : Filter ℕ) ≤ cofinite ∧ WeakP (u x)) ∧
      ∀ x y, x ≠ y → ∀ f : ℕ → ℕ, (u x).map f ≠ u y := by
  obtain ⟨D, hcard, hD, hne⟩ := SelectiveLimits.exists_many h
  have h1 : #(Stage → Bool) = #D := by
    rw [hcard, ← power_def, mk_bool, BernsteinRecursion.cardinal_index]
  obtain ⟨e⟩ := Cardinal.eq.1 h1
  refine ⟨fun x ↦ (e x).val, fun x ↦ ⟨(hD _ (e x).property).1, fun g hg ↦ ?_⟩,
    fun x y hxy f hf ↦ hxy (e.injective (Subtype.ext ?_))⟩
  · obtain ⟨S, hS, hSg⟩ := SelectiveLimits.exists_mem_notMem
      (u := ⟨(e x).val, (hD _ (e x).property).1⟩) (hD _ (e x).property).2
      (C := range fun k ↦ ⟨g k, (hg k).1⟩) (countable_range _) (by
        rintro ⟨k, hk⟩
        exact (hg k).2 (congrArg Subtype.val hk))
    exact ⟨S, hS, fun k ↦ hSg _ (mem_range_self k)⟩
  · exact hne _ (e x).property _ (e y).property
      (SelectiveLimits.selective_map (hD _ (e x).property).2 hf (hD _ (e y).property).1).2

/-- There are `2 ^ 𝔠` pairwise Rudin–Keisler incomparable weak P-points. -/
theorem exists_family :
    ∃ u : (Stage → Bool) → Ultrafilter ℕ, (∀ x, (u x : Filter ℕ) ≤ cofinite ∧ WeakP (u x)) ∧
      ∀ x y, x ≠ y → ∀ f : ℕ → ℕ, (u x).map f ≠ u y := by
  rcases aleph_one_le_continuum.eq_or_lt with h | h
  · exact exists_family_of_eq h.symm
  · exact exists_family_of_lt h

end TopologyByExample.OpenProblems.Resolved.IncomparablePoints

end
