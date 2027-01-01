/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.CichonDiagram

/-!
# Matching prescribed sets by a partial selector

A function on the block labels selects the points where it inverts the labelling.
Every infinite set meets infinitely many blocks, so changing one unrestricted
coordinate can produce an arbitrarily late match in that set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.Alpha.RowGraphs

open CardinalCharacteristics

private theorem meagre_finite_matches {I D : Set ℕ} {d : ℕ → ℕ}
    (hd : ∀ i, {n ∈ I | d n = i}.Finite) (hsub : D ⊆ I) (hi : D.Infinite) :
    IsMeagre {f : ℕ → ℕ | (D ∩ {n ∈ I | f (d n) = n}).Finite} := by
  have bad (k : ℕ) :
      IsNowhereDense {f : ℕ → ℕ | ∀ n ∈ D, k ≤ n → f (d n) ≠ n} := by
    have hc : IsClosed {f : ℕ → ℕ | ∀ n ∈ D, k ≤ n → f (d n) ≠ n} := by
      simp only [ofPred_forall]
      refine isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ ?_
      change IsClosed ((fun f : ℕ → ℕ ↦ f (d n)) ⁻¹' {m | m ≠ n})
      exact (isClosed_discrete _).preimage (continuous_apply (d n))
    rw [hc.isNowhereDense_iff, ← not_nonempty_iff_eq_empty]
    rintro ⟨f, hf⟩
    obtain ⟨s, u, hu, hs⟩ := isOpen_pi_iff.mp isOpen_interior f hf
    have hfin := s.finite_toSet.biUnion (t := fun i ↦ {n ∈ I | d n = i}) fun i _ ↦ hd i
    obtain ⟨n, hn, hk⟩ := (hi.sdiff hfin).exists_gt k
    have hg : Function.update f (d n) n ∈ (s : Set ℕ).pi u := by
      intro i his
      have hne : i ≠ d n := fun he ↦ hn.2 (mem_iUnion₂.mpr ⟨i, his, hsub hn.1, he.symm⟩)
      rw [Function.update_of_ne hne]
      exact (hu i his).2
    exact interior_subset (hs hg) n hn.1 hk.le (Function.update_self _ _ _)
  refine (isMeagre_iUnion fun k ↦ (bad k).isMeagre).mono ?_
  intro f hf
  obtain ⟨m, hm⟩ := hf.bddAbove
  exact mem_iUnion.mpr ⟨m + 1, fun n hn hk he ↦ (hm ⟨hn, hsub hn, he⟩).not_gt hk⟩

/-- Given fewer than cov(ℳ) test sets, a partial selector for the finite blocks
of `I` meets each infinite test set contained in `I` infinitely often. -/
theorem match_blocks {I : Set ℕ} (d : ℕ → ℕ) (hd : ∀ i, {n ∈ I | d n = i}.Finite)
    (F : Set (Set ℕ)) (hf : #F < meagreCoveringNumber) :
    ∃ A ⊆ I, Set.InjOn d A ∧ ∀ D ∈ F, D ⊆ I → D.Infinite → (D ∩ A).Infinite := by
  let J := {D ∈ F | D ⊆ I ∧ D.Infinite}
  let bad (D : Set ℕ) := {f : ℕ → ℕ | (D ∩ {n ∈ I | f (d n) = n}).Finite}
  have hj : #J ≤ #F := mk_le_mk_of_subset (fun _ h ↦ h.1)
  have h := sUnion_ne_univ_of_mk_lt_meagreCoveringNumber (ℱ := bad '' J)
    (by rintro _ ⟨D, hD, rfl⟩; exact meagre_finite_matches hd hD.2.1 hD.2.2)
    (mk_image_le.trans_lt (hj.trans_lt hf))
  obtain ⟨f, hgood⟩ := (ne_univ_iff_exists_notMem _).mp h
  refine ⟨{n ∈ I | f (d n) = n}, fun _ hn ↦ hn.1, ?_, ?_⟩
  · exact fun _ hm _ hn he ↦ hm.2.symm.trans ((congrArg f he).trans hn.2)
  · exact fun D hD hs hi hfin ↦ hgood ⟨bad D, ⟨D, ⟨hD, hs, hi⟩, rfl⟩, hfin⟩

end TopologyByExample.Alpha.RowGraphs
