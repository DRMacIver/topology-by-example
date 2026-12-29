/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LabelledAutomorphisms.Category
public import TopologyByExample.Theorems.LabelledAutomorphisms.Splitting
import Mathlib.Tactic.Lemma

/-!
# Reducing a family of selectors for an automorphism to a countable family

Suppose each subset of B is lifted correctly by some member of a small continuous
family. For each member take its countably many coordinate maps, one for each
basic cylinder. If each list fails somewhere, split a generic input at the failure
for its own correct member. The closed equalities between the three correct
values then hold throughout a cylinder, which forces the coordinate map for that
cylinder to work at the claimed failure.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial.Labelled

open Set Filter Topology PN UnionH Cardinal

variable {Φ F G H : Set ℕ → Set ℕ} {B A x : Set ℕ} {ι : Type}

private lemma combine_correct (hΦ : LiftedHom Φ)
    (hg : G (x ∩ A) =* Φ ((x ∩ A) ∩ B)) (hh : H (x \ A) =* Φ ((x \ A) ∩ B)) :
    combine A (Φ A) G H x =* Φ (x ∩ B) := by
  have hl := (hg.inter (AlmostEq.refl (Φ A))).trans (hΦ.inter _ A).symm
  have hr := (hh.diff (AlmostEq.refl (Φ A))).trans (lift_diff hΦ _ A).symm
  have he : ((x ∩ A) ∩ B) ∩ A ∪ ((x \ A) ∩ B) \ A = x ∩ B := by
    ext n
    simp only [mem_union, mem_inter_iff, Set.mem_sdiff]
    tauto
  exact ((hl.union hr).trans (hΦ.union _ _).symm).trans (by rw [he]; exact AlmostEq.refl _)

private lemma interior_residual {U : Set (Set ℕ)} (hu : IsClosed U) :
    ∀ᶠ x in residual _, x ∈ U → x ∈ interior U := by
  have hd : Dense (Uᶜ ∪ interior U) := by
    rw [dense_iff_inter_open]
    intro V hv hv'
    by_cases h : V ⊆ U
    · obtain ⟨y, hy⟩ := hv'
      exact ⟨y, hy, Or.inr (interior_maximal h hv hy)⟩
    · obtain ⟨y, hy, hy'⟩ := not_subset.mp h
      exact ⟨y, hy, Or.inl hy'⟩
  filter_upwards [residual_of_dense_open (hu.isOpen_compl.union isOpen_interior) hd]
  exact fun _ h hx ↦ h.resolve_left (not_not.mpr hx)

/-- At a generic point of eventual agreement, the same tail agrees on a whole cylinder. -/
lemma local_agreement (hf : Continuous F) (hg : Continuous G) :
    ∀ᶠ x in residual _, F x =* G x →
      ∃ (w : ℕ × Finset ℕ) (N : ℕ), x ∈ window w ∧
        ∀ n ≥ N, ∀ y ∈ window w, n ∈ F y ↔ n ∈ G y := by
  let U := fun N : ℕ ↦ ⋂ n ≥ N, {y | n ∈ F y ↔ n ∈ G y}
  have hc (N : ℕ) : IsClosed (U N) :=
    isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦ (isClopen_agree hf hg n).isClosed
  have hall : ∀ᶠ x in residual _, ∀ N, x ∈ U N → x ∈ interior (U N) :=
    eventually_countable_forall.mpr fun N ↦ interior_residual (hc N)
  filter_upwards [hall] with x hx he
  obtain ⟨N, hN⟩ := almostEq_iff_eventually.mp he
  obtain ⟨w, hw, hs⟩ := exists_window_subset isOpen_interior (hx N (mem_iInter₂.mpr hN))
  exact ⟨w, N, hw, fun n hn _ hy ↦ mem_iInter₂.mp (interior_subset (hs hy)) n hn⟩

private lemma residual_forall (hMA : SetTheory.MartinsAxiomKappa ℵ₁) (hi : #ι ≤ ℵ₁)
    {P : Set ℕ → ι → Prop} (h : ∀ i, ∀ᶠ x in residual _, P x i) :
    ∀ᶠ x in residual _, ∀ i, P x i :=
  mem_of_superset (hMA.iInter_mem_residual hi (A := fun i ↦ {x | P x i}) h)
    fun _ hx ↦ mem_iInter.mp hx

private lemma candidate_correct (hΦ : LiftedHom Φ) (ha : A ⊆ B)
    {w : ℕ × Finset ℕ} {N : ℕ} (hin : {n ∈ Φ B | ¬ ∃ d, Active F w n d}.Finite)
    (he : ∀ n ≥ N, ∀ y ∈ window w, n ∈ F y ↔ n ∈ combine A (Φ A) G H y) :
    candidate (Φ B) F w A =* Φ A := by
  have hi := hΦ.inter A B
  rw [inter_eq_left.mpr ha] at hi
  refine AlmostEq.of_symmDiff_subset (((finite_Iio N).union hin).union hi) fun n hn ↦ ?_
  by_cases hN : n < N
  · exact Or.inl (Or.inl hN)
  have hN' := le_of_not_gt hN
  by_cases hb : n ∈ Φ B
  · by_cases hd : ∃ d, Active F w n d
    · have h := coord_mem_iff hd (he n hN')
      simp [candidate, symmDiff_def, hb, h] at hn
    · exact Or.inl (Or.inr ⟨hb, hd⟩)
  · simp only [candidate, mem_ofPred_eq, hb, false_and, symmDiff_def, mem_union,
      Set.mem_sdiff, mem_inter_iff] at hn ⊢
    tauto

/-- Under MA(ℵ₁), a cover of the lift by at most ℵ₁ continuous functions gives
a countable continuous cover on the same power set. -/
theorem mem_Jsigma_of_small_continuous (hMA : SetTheory.MartinsAxiomKappa ℵ₁)
    (hΦ : LiftedAut Φ) (hi : #ι ≤ ℵ₁) (B : Set ℕ) (F : ι → Set ℕ → Set ℕ)
    (hc : ∀ i, Continuous (F i)) (hcov : ∀ x, ∃ i, F i x =* Φ (x ∩ B)) : B ∈ Jsigma Φ := by
  classical
  suffices ∃ i, ∀ A ⊆ B, ∃ w, candidate (Φ B) (F i) w A =* Φ A by
    obtain ⟨i, hi'⟩ := this
    obtain ⟨e, he⟩ := exists_surjective_nat (ℕ × Finset ℕ)
    refine ⟨fun n ↦ candidate (Φ B) (F i) (e n), fun _ ↦ continuous_candidate _ _ _, ?_⟩
    intro A ha
    obtain ⟨w, hw⟩ := hi' A ha
    obtain ⟨n, rfl⟩ := he w
    exact ⟨n, hw⟩
  by_contra! h
  choose A ha hbad using h
  have hgen := residual_forall hMA hi fun i ↦ residual_forall hMA hi fun j ↦
    residual_forall hMA hi fun k ↦ local_agreement (hc i)
      (continuous_combine (A i) (Φ (A i)) (hc j) (hc k))
  have hact : ∀ᶠ x in residual _, ∀ i w, x ∈ window w → F i x =* Φ (x ∩ B) →
      {n ∈ Φ B | ¬ ∃ d, Active (F i) w n d}.Finite :=
    residual_forall hMA hi fun i ↦ eventually_countable_forall.mpr fun w ↦
      active_residual hΦ B (hc i) w
  obtain ⟨x, hx, hx'⟩ := (dense_of_mem_residual (inter_mem hgen hact)).nonempty
  obtain ⟨i, hi'⟩ := hcov x
  obtain ⟨j, hj⟩ := hcov (x ∩ A i)
  obtain ⟨k, hk⟩ := hcov (x \ A i)
  have he := hi'.trans (combine_correct hΦ.toLiftedHom hj hk).symm
  obtain ⟨w, N, hw, hN⟩ := hx i j k he
  exact hbad i w (candidate_correct hΦ.toLiftedHom (ha i) (hx' i w hw hi') hN)

/-- Baire measurability relative to the power set is enough. -/
theorem mem_Jsigma_of_small_baire (hMA : SetTheory.MartinsAxiomKappa ℵ₁) (hΦ : LiftedAut Φ)
    (hi : #ι ≤ ℵ₁) (Θ : ι → Set ℕ → Set ℕ)
    (hc : ∀ i, ∀ V : Set (Set ℕ), IsOpen V →
      BaireMeasurableSet {x : Cyl B ∅ ∅ | Θ i x.val ∈ V})
    (hcov : ∀ x ⊆ B, ∃ i, Θ i x =* Φ x) : B ∈ Jsigma Φ := by
  obtain ⟨F, hF, h⟩ := continuous_selectors_of_baireMeasurable hΦ.toLiftedHom
    (fun _ hR ↦ hMA.iInter_mem_residual hi hR) Θ hc hcov
  have his : #(ι × ι) ≤ ℵ₁ := by
    rw [mk_prod, lift_id]
    exact Cardinal.mul_le_of_le (aleph0_le_aleph 1) hi hi
  exact mem_Jsigma_of_small_continuous hMA hΦ his B (fun i x ↦ F i (x ∩ B))
    (fun i ↦ (hF i).comp (continuous_inter_const B)) (fun x ↦ h _ inter_subset_right)

end TopologyByExample.OpenProblems.Solutions.OcaTrivial.Labelled
