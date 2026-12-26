/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OscillatingSupportPatterns
import all TopologyByExample.Spaces.OscillatingSupports

/-!
# Open sets in the oscillating supports

In a nonempty open set one can specify either value at every valid
label outside a finite set. Points in a countable family vanish
simultaneously at every sufficiently high rank. At rank zero each
individual point has a clopen truth set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.OscillatingSupports

/-- A nonempty open set can force values at only finitely many valid labels. -/
theorem free_columns {U : Set Space} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ K : Set Label, K.Finite ∧ ∀ d, Valid d → d ∉ K → ∀ b : Bool, ∃ x ∈ U, x.val d = b := by
  classical
  obtain ⟨x, hx⟩ := hn
  obtain ⟨K, hk, hv, he⟩ := basic_at ho (rep x) (rep_valid x) (by rwa [rep_eq])
  refine ⟨K, hk, fun d hd h b ↦ ?_⟩
  let f := Function.update (raw (rep x)) d b
  have hi : ∀ e ∈ insert d K, Valid e := by
    rintro e (rfl | hm)
    · exact hd
    exact hv e hm
  obtain ⟨y, hy⟩ := finite_pattern (hk.insert d) hi f
  refine ⟨y, ?_, (hy (mem_insert _ _)).trans (Function.update_self _ _ _)⟩
  rw [← rep_eq y]
  apply he
  intro e hK
  have hy' := hy (mem_insert_of_mem d hK)
  have hr : row (rep y) = y.val := congrArg Subtype.val (rep_eq y)
  unfold f at hy'
  rw [← hr, Function.update_of_ne (show e ≠ d from fun h' ↦ h (h' ▸ hK))] at hy'
  simpa only [row, hv e hK, ↓reduceIte] using hy'

/-- The closure of each countable subset has empty interior. -/
theorem nowhereDense_countable {D : Set Space} (hc : D.Countable) : IsNowhereDense D := by
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (hc.image fun x ↦ (rep x).1)
  unfold IsNowhereDense
  by_contra h
  obtain ⟨K, hk, hK⟩ := free_columns isOpen_interior (ne_empty_iff_nonempty.mp h)
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (hk.image Prod.fst).countable
  obtain ⟨α, hα⟩ := exists_gt (max β γ)
  obtain ⟨d, hd, hv⟩ := exists_rank α
  have hn : d ∉ K := fun h ↦ hα.not_ge
    (hd ▸ (hγ (mem_image_of_mem Prod.fst h)).trans (le_max_right _ _))
  have hs : closure D ⊆ {x : Space | x.val d = false} := by
    refine closure_minimal (fun x hx ↦ ?_)
      (isClosed_eq ((continuous_apply d).comp continuous_subtypeVal) continuous_const)
    have he : (rep x).1 ≤ d.1 := by
      rw [hd]
      exact (hβ (mem_image_of_mem _ hx)).trans ((le_max_left _ _).trans hα.le)
    rw [← rep_eq x]
    change row (rep x) d = false
    simp only [row, hv, ↓reduceIte, above he]
  obtain ⟨x, hx, he⟩ := hK d hv hn true
  exact Bool.false_ne_true ((show x.val d = false from hs (interior_subset hx)).symm.trans he)

/-- No countable set can be dense. -/
theorem not_separable : ¬SeparableSpace Space := by
  intro h
  obtain ⟨D, hc, hd⟩ := h.exists_countable_dense
  have hn := nowhereDense_countable hc
  have : Nonempty Space := nonempty
  simp only [IsNowhereDense, hd.closure_eq, interior_univ, univ_eq_empty_iff,
    not_isEmpty_of_nonempty] at hn

/-- All codes are valid at the bottom rank. -/
theorem valid_bottom (q : Code) : Valid (⊥, q) := by
  rw [valid_iff]
  have h : earlier ⊥ = ∅ := by ext; simp [earlier]
  exact ⟨by simp [h, Coded], ⊥, le_rfl, by simp [h, Sparse]⟩

/-- Each row reads continuously on the full code space at rank zero. -/
theorem continuous_bottom (x : Space) : Continuous (fun q : Code ↦ x.val (⊥, q)) := by
  have hc : Continuous (fun q : Code ↦ raw (rep x) (⊥, q)) := by
    rw [continuous_iff_continuousAt]
    intro q
    obtain ⟨n, hn, he⟩ := local_row (rep_valid x) (⊥, q) (valid_bottom q)
    refine ContinuousAt.congr (f := fun _ ↦ raw (rep x) (⊥, q)) continuousAt_const ?_
    filter_upwards [(basic n).isClopen'.2.mem_nhds hn] with p hp
    exact (he (⊥, p) (valid_bottom p) rfl hp).symm
  have hr : row (rep x) = x.val := congrArg Subtype.val (rep_eq x)
  rw [← hr]
  simpa only [row, valid_bottom, ↓reduceIte] using hc

private theorem clopen_truth (x : Space) : IsClopen {q : Code | x.val (⊥, q) = true} :=
  ⟨isClosed_singleton.preimage (continuous_bottom x),
    (isOpen_discrete ({true} : Set Bool)).preimage (continuous_bottom x)⟩

/-- The clopen truth sets at rank zero partition the space into countably many
closed sets of empty interior. -/
theorem meagre : IsMeagre (univ : Set Space) := by
  classical
  let F (n : ℕ) := {x : Space | ∀ q : Code, x.val (⊥, q) = decide (q ∈ basic n)}
  have hcov : univ ⊆ ⋃ n, F n := by
    intro x _
    obtain ⟨n, hn⟩ := basic_surjective ⟨_, clopen_truth x⟩
    refine mem_iUnion.mpr ⟨n, fun q ↦ ?_⟩
    rw [hn]
    exact Bool.eq_iff_iff.mpr (by rw [decide_eq_true_eq]; rfl)
  refine (isMeagre_iUnion (f := F) fun n ↦ IsNowhereDense.isMeagre ?_).mono hcov
  have hc : IsClosed (F n) := by
    rw [show F n = ⋂ q : Code, {x : Space | x.val (⊥, q) = decide (q ∈ basic n)}
      from by ext; simp only [F, mem_ofPred_eq, mem_iInter]]
    exact isClosed_iInter fun q ↦
      isClosed_eq ((continuous_apply _).comp continuous_subtypeVal) continuous_const
  rw [hc.isNowhereDense_iff]
  by_contra h
  obtain ⟨K, hk, hK⟩ := free_columns isOpen_interior (ne_empty_iff_nonempty.mp h)
  obtain ⟨q, hq⟩ := (hk.image Prod.snd).exists_notMem
  obtain ⟨x, hx, he⟩ := hK (⊥, q) (valid_bottom q)
    (fun h ↦ hq ⟨_, h, rfl⟩) (!(decide (q ∈ basic n)))
  have hx' : x ∈ F n := interior_subset hx
  rw [hx' q] at he
  exact (Bool.not_eq_self _).mp he.symm

end TopologyByExample.OscillatingSupports
