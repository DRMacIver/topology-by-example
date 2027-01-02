/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Ideal
public import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Finite covers modulo an ideal

An ultrafilter avoiding the ideal sees some member of the cover
whenever it sees the set to cover. Compactness gives a finite cover
up to an error in the ideal. The proof uses the filter of sets whose
complements admit such a finite cover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Filter

namespace TopologyByExample.Alpha.Transversal.Separation.Thinning

/-- If every ultrafilter avoiding the ideal and containing K contains
an admissible set, finitely many admissible sets cover K modulo the ideal. -/
public theorem finite_cover {X Y : Type*} {H : Order.Ideal (Set X)} {K : Set X}
    (U : Y → Set X) (P : Y → Prop)
    (h : ∀ μ : Ultrafilter X, (∀ V ∈ μ, V ∉ H) → K ∈ μ → ∃ y, P y ∧ U y ∈ μ) :
    ∃ T : Set Y, T.Finite ∧ (∀ y ∈ T, P y) ∧ (K \ ⋃ y ∈ T, U y) ∈ H := by
  let F : Filter X :=
    { sets := {A | ∃ T : Set Y, T.Finite ∧ (∀ y ∈ T, P y) ∧
        ((K \ A) \ ⋃ y ∈ T, U y) ∈ H}
      univ_sets := ⟨∅, finite_empty, fun _ he ↦ (notMem_empty _ he).elim,
        H.lower (show _ ⊆ (∅ : Set X) from fun _ hx ↦ (hx.1.2 trivial).elim) H.bot_mem⟩
      sets_of_superset := by
        rintro A B ⟨T, hf, hp, hm⟩ hs
        exact ⟨T, hf, hp, H.lower
          (sdiff_subset_sdiff (sdiff_subset_sdiff Subset.rfl hs) Subset.rfl) hm⟩
      inter_sets := by
        rintro A B ⟨T, hf, hp, hm⟩ ⟨S, hg, hq, hn⟩
        refine ⟨T ∪ S, hf.union hg, fun y hy ↦ hy.elim (hp y) (hq y),
          H.lower ?_ (Order.Ideal.sup_mem hm hn)⟩
        rintro x ⟨⟨hx, hxy⟩, hxu⟩
        by_cases ha : x ∈ A
        · right
          refine ⟨⟨hx, fun hb ↦ hxy ⟨ha, hb⟩⟩, fun hu ↦ ?_⟩
          obtain ⟨y, hy, hy'⟩ := mem_iUnion₂.mp hu
          exact hxu (mem_iUnion₂.mpr ⟨y, Or.inr hy, hy'⟩)
        left
        refine ⟨⟨hx, ha⟩, fun hu ↦ ?_⟩
        obtain ⟨y, hy, hy'⟩ := mem_iUnion₂.mp hu
        exact hxu (mem_iUnion₂.mpr ⟨y, Or.inl hy, hy'⟩) }
  have he : (∅ : Set X) ∈ F := by
    apply mem_iff_ultrafilter.mpr
    intro μ hμ
    have ha (A : Set X) (hs : K ∩ A ∈ H) : A ∉ μ := by
      apply Ultrafilter.compl_mem_iff_notMem.mp
      apply hμ
      refine ⟨∅, finite_empty, fun _ hx ↦ (notMem_empty _ hx).elim, H.lower ?_ hs⟩
      exact fun _ hx ↦ ⟨hx.1.1, not_not.mp hx.1.2⟩
    have hk : K ∈ μ := Ultrafilter.compl_notMem_iff.mp (ha _
      (H.lower (show K ∩ Kᶜ ⊆ ∅ from fun _ hx ↦ (hx.2 hx.1).elim) H.bot_mem))
    obtain ⟨y, hy, hm⟩ := h μ (fun A hA hH ↦ ha A (H.lower inter_subset_right hH) hA) hk
    exfalso
    apply Ultrafilter.compl_notMem_iff.mpr hm
    apply hμ
    refine ⟨{y}, finite_singleton _, by simpa using hy, H.lower ?_ H.bot_mem⟩
    exact fun _ hx ↦ (hx.2 (mem_iUnion₂.mpr ⟨y, rfl, not_not.mp hx.1.2⟩)).elim
  obtain ⟨T, hf, hp, hm⟩ := he
  exact ⟨T, hf, hp, by simpa using hm⟩

end TopologyByExample.Alpha.Transversal.Separation.Thinning
