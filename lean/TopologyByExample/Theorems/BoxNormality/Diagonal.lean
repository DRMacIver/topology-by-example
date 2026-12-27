/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoxNormality.Power

/-!
# A non-Fσ box

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.BoxNormality.Power

open Set TopologicalSpace

variable {T : Type*} [TopologicalSpace T] {D : Set T} {p : T} {n : ℕ}

/-- The first n coordinates are frozen. The tail still has p in every factor. -/
private structure Stage (D : Set T) (p : T) (n : ℕ) where
  U : ℕ → Set T
  frozen : ∀ i < n, ∃ x ∈ D, U i = {x}
  free : ∀ i, n ≤ i → IsOpen (U i) ∧ p ∈ U i

private def startStage (D : Set T) (p : T) : Stage D p 0 :=
  ⟨fun _ ↦ univ, fun i hi ↦ (Nat.not_lt_zero i hi).elim,
    fun _ _ ↦ ⟨isOpen_univ, mem_univ _⟩⟩

private theorem Stage.step (s : Stage D p n) (hp : p ∈ closure D) (hn : p ∉ D)
    {F : Set (Power T)} (hc : IsClosed F) (hF : F ⊆ box (fun _ ↦ D)) :
    ∃ t : Stage D p (n + 1), (∀ i, t.U i ⊆ s.U i) ∧ box t.U ⊆ Fᶜ := by
  classical
  have h (i : ℕ) : ∃ x ∈ s.U i, n ≤ i → x = p := by
    rcases lt_or_ge i n with hi | hi
    · obtain ⟨x, _, he⟩ := s.frozen i hi
      exact ⟨x, he.symm ▸ mem_singleton _, fun h ↦ (hi.not_ge h).elim⟩
    · exact ⟨p, (s.free i hi).2, fun _ ↦ rfl⟩
  choose x hx he using h
  have hnot : (⟨x⟩ : Power T) ∈ Fᶜ := fun h ↦ hn (he n le_rfl ▸
    (show x n ∈ D from hF h n))
  obtain ⟨_, ⟨V, hv, rfl⟩, hxv, hsub⟩ := basis.isOpen_iff.mp hc.isOpen_compl _ hnot
  have hfree (i : ℕ) (hi : n ≤ i) : IsOpen (s.U i ∩ V i) ∧ p ∈ s.U i ∩ V i := by
    refine ⟨(s.free i hi).1.inter (hv i), (s.free i hi).2, ?_⟩
    exact he i hi ▸ (show x i ∈ V i from hxv i)
  obtain ⟨z, hz, hzd⟩ := mem_closure_iff.mp hp _ (hfree n le_rfl).1 (hfree n le_rfl).2
  let W (i : ℕ) := if i = n then ({z} : Set T) else s.U i ∩ V i
  have hw (i : ℕ) : W i ⊆ s.U i ∩ V i := by
    by_cases hi : i = n
    · simpa [W, hi] using hz
    simp [W, hi]
  refine ⟨⟨W, ?_, ?_⟩, fun i ↦ (hw i).trans inter_subset_left,
    fun _ h ↦ hsub fun i ↦ (hw i (h i)).2⟩
  · intro i hi
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
    · obtain ⟨y, hy, hy'⟩ := s.frozen i hi
      have heq : x i = y := mem_singleton_iff.mp (hy' ▸ hx i)
      refine ⟨y, hy, ?_⟩
      have hyV : y ∈ V i := heq ▸ (show x i ∈ V i from hxv i)
      simp [W, hi.ne, hy', inter_eq_left.mpr (singleton_subset_iff.mpr hyV)]
    · exact ⟨z, hzd, by simp [W]⟩
  · intro i hi
    have hil : n < i := hi
    simp only [W, hil.ne', ↓reduceIte]
    exact hfree _ hil.le

/-- In the box topology the power of a nonclosed set is never Fσ.
No separation, countability or compactness of the factor is required. -/
theorem not_countable_closed_cover (hp : p ∈ closure D) (hn : p ∉ D) :
    ¬∃ F : ℕ → Set (Power T), (∀ n, IsClosed (F n)) ∧ box (fun _ ↦ D) = ⋃ n, F n := by
  classical
  rintro ⟨F, hc, he⟩
  have hs (n : ℕ) (s : Stage D p n) := s.step hp hn (hc n)
    (he.symm ▸ subset_iUnion F n)
  choose next hnext avoid using hs
  let s : ∀ n, Stage D p n := Nat.rec (startStage D p) next
  have hm (i : ℕ) : Antitone fun m ↦ (s m).U i :=
    antitone_nat_of_succ_le fun m ↦ hnext m (s m) i
  choose a ha he' using fun i ↦ (s (i + 1)).frozen i (Nat.lt_succ_self i)
  obtain ⟨n, hn⟩ := mem_iUnion.mp (he.subset (show (⟨a⟩ : Power T) ∈ box (fun _ ↦ D) from ha))
  apply avoid n (s n) _ hn
  change ∀ i, a i ∈ (s (n + 1)).U i
  intro i
  rcases le_total (n + 1) (i + 1) with h | h
  · exact hm i h (show a i ∈ (s (i + 1)).U i by simp [he' i])
  obtain ⟨y, _, hy⟩ := (s (n + 1)).frozen i h
  have hy' : y ∈ (s (i + 1)).U i := hm i h (show y ∈ (s (n + 1)).U i by simp [hy])
  rwa [hy, mem_singleton_iff, eq_comm, ← mem_singleton_iff, ← he' i]

end TopologyByExample.BoxNormality.Power
