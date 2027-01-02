/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOverlap.Plans

/-!
# Ultrafilters and infinite subunions

For a P-point, point-finitely many small sets have an infinite
subfamily with small union. For the compact-incidence version of
this conclusion we show closure under countable ultrafilter sums.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter

namespace TopologyByExample.Alpha.Overlap

variable {X : Type} {s : ℕ → Set X}

/-- One can thin a point-finite sequence of finite sets to a pairwise
disjoint one on any prescribed infinite set of indices. -/
theorem disjoint_subsequence (hp : PointFinite s) {I : Set ℕ} (hi : I.Infinite)
    (hf : ∀ n, (s n).Finite) :
    ∃ J ⊆ I, J.Infinite ∧ J.Pairwise (Disjoint on s) := by
  have step (n : ℕ) : ∃ k ∈ I, n < k ∧ ∀ j ≤ n, Disjoint (s j) (s k) := by
    have ht := (finite_Iic n).biUnion fun j _ ↦ (hf j).biUnion fun x _ ↦ hp x
    obtain ⟨k, ⟨hk, h⟩, hn⟩ := (hi.sdiff ht).exists_gt n
    refine ⟨k, hk, hn, fun j hj ↦ disjoint_left.mpr fun x hx hx' ↦ h ?_⟩
    exact mem_iUnion₂.mpr ⟨j, hj, mem_iUnion₂.mpr ⟨x, hx, hx'⟩⟩
  choose f hfi hm hd using step
  obtain ⟨a, ha⟩ := hi.nonempty
  let g (n : ℕ) := Nat.rec (motive := fun _ ↦ ℕ) a (fun _ k ↦ f k) n
  have hg : StrictMono g := strictMono_nat_of_lt_succ fun i ↦ hm _
  have hs : range g ⊆ I := by
    rintro _ ⟨_ | k, rfl⟩
    · exact ha
    exact hfi _
  have hh {i j} (h : i < j) : Disjoint (s (g i)) (s (g j)) := by
    cases j with
    | zero => exact (Nat.not_lt_zero _ h).elim
    | succ j => exact hd (g j) _ (hg.monotone (Nat.le_of_lt_succ h))
  refine ⟨range g, hs, infinite_range_of_injective hg.injective, ?_⟩
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne
  rcases lt_or_gt_of_ne (show i ≠ j from fun h ↦ hne (congrArg g h)) with h | h
  · exact hh h
  exact (hh h).symm

/-- The compact-incidence subunion property of an ultrafilter. -/
def Thin (u : Ultrafilter X) : Prop :=
  ∀ s : ℕ → Set X, CompactIncidence s → ∀ I : Set ℕ, I.Infinite →
    (∀ n ∈ I, s n ∉ u) → ∃ J ⊆ I, J.Infinite ∧ (⋃ n ∈ J, s n) ∉ u

/-- On a P-point, small sets from a point-finite family admit an
infinite small subunion. -/
theorem small_subunion_of_pointFinite (u : Ultrafilter X)
    (hu : ∀ A : ℕ → Set X, (∀ n, A n ∈ u) → ∃ B ∈ u, ∀ n, (B \ A n).Finite)
    (hp : PointFinite s) {I : Set ℕ} (hi : I.Infinite) (hs : ∀ n ∈ I, s n ∉ u) :
    ∃ J ⊆ I, J.Infinite ∧ (⋃ n ∈ J, s n) ∉ u := by
  classical
  let t (n : ℕ) := if n ∈ I then s n else ∅
  have ht (n) : (t n)ᶜ ∈ u := by
    rw [Ultrafilter.compl_mem_iff_notMem]
    by_cases hn : n ∈ I
    · simpa [t, hn] using hs n hn
    simp [t, hn]
  obtain ⟨B, hb, hf⟩ := hu _ ht
  let r n := B ∩ t n
  have hr (n) : r n ⊆ s n := by
    by_cases hn : n ∈ I
    · simpa only [r, t, ite_eq_left hn] using (inter_subset_right : B ∩ s n ⊆ s n)
    simp [r, t, hn]
  have hp' : PointFinite r := fun x ↦ (hp x).subset fun n hn ↦ hr n hn
  obtain ⟨K, hk, hi', hd⟩ := disjoint_subsequence hp' hi
    fun n ↦ by simpa only [sdiff_compl, r] using hf n
  obtain ⟨J, hj, hJ, hn⟩ := small_subunion u hi' hd
  refine ⟨J, hj.trans hk, hJ, fun h ↦ hn (mem_of_superset (inter_mem hb h) ?_)⟩
  intro x hx
  obtain ⟨n, hnj, hnx⟩ := mem_iUnion₂.mp hx.2
  exact mem_iUnion₂.mpr ⟨n, hnj, hx.1, by simpa [t, hk (hj hnj)] using hnx⟩

/-- P-points satisfy the compact-incidence subunion property. -/
theorem thin_of_pseudointersections (u : Ultrafilter X)
    (hu : ∀ A : ℕ → Set X, (∀ n, A n ∈ u) → ∃ B ∈ u, ∀ n, (B \ A n).Finite) : Thin u :=
  fun _ hs _ hi h ↦ small_subunion_of_pointFinite u hu hs.pointFinite hi h

/-- With compact incidences, the large members can be discarded
before applying the subunion property. -/
theorem Thin.subunion {u : Ultrafilter X} (h : Thin u) (hs : CompactIncidence s) :
    ∃ J : Set ℕ, J.Infinite ∧ (⋃ n ∈ J, s n) ∉ u := by
  obtain ⟨J, -, hi, hj⟩ := h _ hs _ (hs u).infinite_compl (fun _ hn ↦ hn)
  exact ⟨J, hi, hj⟩

end TopologyByExample.Alpha.Overlap
