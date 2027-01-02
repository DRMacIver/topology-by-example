/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaPointOverlap
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# All divergent positive row bounds give the same selection problem

Keep a point of row n whenever some row containing that point has a
bound at most g(n). These traces satisfy the prescribed bound. The
remainder eventually misses each fixed row and can therefore be made
disjoint on a further infinite restriction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] {x : X} {s : ℕ → Set X} {g : ℕ → ℕ}

/-- Every row separately has a finite bound on the multiplicities of
its points. -/
def RowBounded (s : ℕ → Set X) : Prop := ∃ h : ℕ → ℕ, RowBound h s

/-- Finite rows can be filled without relaxing the multiplicity bound.
The auxiliary set R will be a row of the original array. -/
theorem HalfFor.pad (h : HalfFor x (RowBound g)) (hg : ∀ n, 0 < g n)
    {R : Set X} (hc : R.Countable) (hi : R.Infinite) (hl : Converges x R)
    (hs : RowBound g s) (hd : ∀ n, (s n).Countable) (he : ∀ n, Converges x (s n)) :
    ∃ A, Converges x A ∧ {n | (s n \ A).Finite}.Infinite := by
  classical
  let F := {n | (s n \ R).Finite}
  rcases F.finite_or_infinite with hf | hf
  swap
  · exact ⟨R, hl, hf⟩
  obtain ⟨p, hp, hdis, hsub⟩ := Rows.split (x := x) (s := fun _ ↦ R)
    fun _ ↦ ⟨hc, hi, hl⟩
  let u (n) := if n ∈ F then p n else s n \ R
  have hu : Rows x u := by
    intro n
    by_cases hn : n ∈ F
    · rw [show u n = p n from ite_eq_left hn]
      exact hp n
    rw [show u n = s n \ R from ite_eq_right hn]
    exact ⟨(hd n).mono sdiff_subset, hn, (he n).subset sdiff_subset⟩
  have hb : RowBound g u := by
    intro n z hz I hI
    by_cases hr : z ∈ R
    · have h₁ (m) (hm : z ∈ u m) : z ∈ p m := by
        unfold u at hm
        split at hm
        · exact hm
        exact (hm.2 hr).elim
      exact rowBound_of_disjoint hg hdis n z (h₁ _ hz) I fun i hi ↦ h₁ _ (hI i hi)
    have h₂ (m) (hm : z ∈ u m) : z ∈ s m := by
      unfold u at hm
      split at hm
      · exact (hr (hsub m hm)).elim
      exact hm.1
    exact hs n z (h₂ _ hz) I fun i hi ↦ h₂ _ (hI i hi)
  obtain ⟨A, ha, hin⟩ := h u hu hb
  refine ⟨R ∪ A, hl.union ha, (hin.sdiff hf).mono ?_⟩
  rintro i ⟨hu, hn⟩
  refine Set.Finite.subset hu ?_
  rw [show u i = s i \ R from ite_eq_right hn]
  exact fun z hz ↦ ⟨⟨hz.1, fun h ↦ hz.2 (.inl h)⟩, fun h ↦ hz.2 (.inr h)⟩

omit [TopologicalSpace X] in
private theorem thin_rows (r : ℕ → Set X)
    (hd : ∀ i, ∀ᶠ n in atTop, Disjoint (r i) (r n)) {I : Set ℕ} (hi : I.Infinite) :
    ∃ b : ℕ → ℕ, Injective b ∧ (∀ n, b n ∈ I) ∧ Pairwise (Disjoint on (r ∘ b)) := by
  let R (i j : ℕ) := i < j ∧ Disjoint (r i) (r j)
  have step (s : Finset ℕ) (_ : ∀ i ∈ s, i ∈ I) : ∃ j ∈ I, ∀ i ∈ s, R i j := by
    obtain ⟨m, hm⟩ := eventually_atTop.mp <|
      (eventually_all_finset s).mpr fun i _ ↦ (eventually_gt_atTop i).and (hd i)
    obtain ⟨j, hj, hle⟩ := hi.exists_gt m
    exact ⟨j, hj, hm _ hle.le⟩
  obtain ⟨b, hb, he⟩ := exists_seq_of_forall_finset_exists (· ∈ I) R step
  have hmono : StrictMono b := fun i j h ↦ (he i j h).1
  refine ⟨b, hmono.injective, hb, fun i j hij ↦ ?_⟩
  rcases hij.lt_or_gt with hlt | hgt
  · exact (he i j hlt).2
  exact (he j i hgt).2.symm

/-- The growth rate, once divergent, is immaterial. -/
theorem halfFor_iff_of_tendsto (hg : ∀ n, 0 < g n) (ht : Tendsto g atTop atTop) :
    HalfFor x (RowBound g) ↔ HalfFor x RowBounded := by
  refine ⟨fun h s hs hb ↦ ?_, fun h ↦ h.mono fun _ hb ↦ ⟨g, hb⟩⟩
  obtain ⟨k, hk⟩ := hb
  let t (n) := {z ∈ s n | ∃ i, z ∈ s i ∧ k i ≤ g n}
  let r (n) := s n \ t n
  have hb : RowBound g t := by
    rintro n z ⟨_, i, hz, hi⟩ I hI
    exact (hk i z hz I fun j hj ↦ (hI j hj).1).trans hi
  obtain ⟨A, ha, hin⟩ := h.pad hg (hs 0).1 (hs 0).2.1 (hs 0).2.2 hb
    (fun i ↦ (hs i).1.mono fun _ hz ↦ hz.1)
    (fun i ↦ (hs i).2.2.subset fun _ hz ↦ hz.1)
  have hdis (i) : ∀ᶠ n in atTop, Disjoint (r i) (r n) :=
    (ht.eventually (eventually_ge_atTop (k i))).mono fun n hn ↦
      disjoint_left.mpr fun z hz he ↦ he.2 ⟨he.1, i, hz.1, hn⟩
  obtain ⟨b, hbi, hbm, hd⟩ := thin_rows r hdis hin
  have hr := (h.half hg).tall_almost_disjoint (s := r ∘ b)
    (fun i ↦ (hs (b i)).1.mono sdiff_subset) (fun i ↦ (hs (b i)).2.2.subset sdiff_subset)
    (fun _ _ hn ↦ finite_empty.subset (disjoint_iff_inter_eq_empty.mp (hd hn)).subset)
  obtain ⟨I, -, hi, B, hb', hI⟩ := hr univ infinite_univ
  refine ⟨A ∪ B, ha.union hb', (hi.image hbi.injOn).mono ?_⟩
  rintro _ ⟨i, hm, rfl⟩
  refine (Set.Finite.union (hbm i) (hI i hm)).subset ?_
  intro z hz
  by_cases ht : z ∈ t (b i)
  · exact .inl ⟨ht, fun ha ↦ hz.2 (.inl ha)⟩
  exact .inr ⟨⟨hz.1, ht⟩, fun hb ↦ hz.2 (.inr hb)⟩

end TopologyByExample.Alpha
