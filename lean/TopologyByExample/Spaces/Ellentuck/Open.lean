/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Ellentuck
import TopologyByExample.Spaces.Ellentuck.Fusion
import Mathlib.Tactic.Choose

/-!
# Completely Ramsey families and the Ellentuck topology

We present Ellentuck intervals using an arbitrary finite subset as stem, with a separate
reservoir. This yields the same completely Ramsey and Ramsey-null families as requiring
the stem to be a prefix. Every open family is completely Ramsey. The key step shows that
if no thinning forces membership, then some thinning preserves this obstruction for
every one-point extension of the stem.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.Ellentuck

/-- The infinite sets obtained by adjoining a subset of the reservoir to the stem. -/
def interval (s : Finset ℕ) (A : Set ℕ) : Set Ellentuck := basic s (↑s ∪ A)

/-- A family is completely Ramsey if every reservoir can be thinned, keeping the
stem, so the resulting interval lies in the family or misses it. -/
def CompletelyRamsey (S : Set Ellentuck) : Prop :=
  ∀ (s : Finset ℕ) (A : Set ℕ), A.Infinite →
    ∃ B ⊆ A, B.Infinite ∧ (interval s B ⊆ S ∨ Disjoint (interval s B) S)

/-- A family is Ramsey null if every reservoir can be thinned, keeping the stem,
to avoid the family. -/
def RamseyNull (S : Set Ellentuck) : Prop :=
  ∀ (s : Finset ℕ) (A : Set ℕ), A.Infinite →
    ∃ B ⊆ A, B.Infinite ∧ Disjoint (interval s B) S

variable {s : Finset ℕ} {A B : Set ℕ} {S U : Set Ellentuck}

/-- An interval with infinite reservoir is nonempty. -/
theorem interval_nonempty (s : Finset ℕ) (hA : A.Infinite) : (interval s A).Nonempty :=
  ⟨⟨↑s ∪ A, hA.mono subset_union_right⟩, subset_union_left, subset_rfl⟩

/-- Intervals are Ellentuck open. -/
theorem isOpen_interval (s : Finset ℕ) (A : Set ℕ) : IsOpen (interval s A) :=
  isOpen_basic _ _

/-- Thinning the reservoir only shrinks the interval. -/
theorem interval_mono (s : Finset ℕ) (h : B ⊆ A) : interval s B ⊆ interval s A :=
  fun _ hX ↦ ⟨hX.1, hX.2.trans (union_subset_union_right _ h)⟩

/-- Fixing one more point from the reservoir shrinks the interval. -/
theorem interval_insert_subset (s : Finset ℕ) {i : ℕ} (hi : i ∈ A) :
    interval (insert i s) A ⊆ interval s A := by
  refine fun X hX ↦ ⟨fun _ hj ↦ hX.1 (Finset.mem_insert_of_mem hj),
    hX.2.trans (union_subset ?_ subset_union_right)⟩
  intro j hj
  exact (Finset.mem_insert.mp hj).elim (fun e ↦ Or.inr (e.symm ▸ hi)) Or.inl

/-- A thinning for a hereditary property of intervals can use either convention on stems. -/
private theorem thin_iff_prefixBasic (P : Set Ellentuck → Prop)
    (h : ∀ U V, U ⊆ V → P V → P U) (s : Finset ℕ) (A : Set ℕ) :
    (∃ B ⊆ A, B.Infinite ∧ P (interval s B)) ↔
    ∃ B ⊆ A, B.Infinite ∧ P (prefixBasic s B) := by
  constructor
  · rintro ⟨B, hBA, hB, hP⟩
    exact ⟨B, hBA, hB, h (prefixBasic s B) (interval s B) (fun _ hX ↦ ⟨hX.1, hX.2.1⟩) hP⟩
  · rintro ⟨B, hBA, hB, hP⟩
    obtain ⟨m, hm⟩ := s.exists_nat_subset_range
    refine ⟨B \ Iic m, sdiff_subset.trans hBA, hB.sdiff (finite_Iic _), h _ _ ?_ hP⟩
    intro X hX
    refine ⟨hX.1, (interval_mono s sdiff_subset hX).2, fun k hk hks j hj ↦ ?_⟩
    exact (Finset.mem_range.mp (hm hj)).trans (lt_of_not_ge ((hX.2 hk).resolve_left hks).2)

/-- Equivalent formulation using intervals where the stem is an initial segment. -/
theorem completelyRamsey_iff_prefixBasic :
    CompletelyRamsey S ↔ ∀ (s : Finset ℕ) (A : Set ℕ), A.Infinite →
      ∃ B ⊆ A, B.Infinite ∧ (prefixBasic s B ⊆ S ∨ Disjoint (prefixBasic s B) S) := by
  apply forall_congr' fun s ↦ forall_congr' fun A ↦ forall_congr' fun _ ↦ ?_
  exact thin_iff_prefixBasic (fun U ↦ U ⊆ S ∨ Disjoint U S)
    (fun _ _ h ↦ Or.imp (h.trans ·) (Disjoint.mono_left h)) s A

/-- Equivalent formulation of Ramsey nullity using initial segments. -/
theorem ramseyNull_iff_prefixBasic :
    RamseyNull S ↔ ∀ (s : Finset ℕ) (A : Set ℕ), A.Infinite →
      ∃ B ⊆ A, B.Infinite ∧ Disjoint (prefixBasic s B) S := by
  apply forall_congr' fun s ↦ forall_congr' fun A ↦ forall_congr' fun _ ↦ ?_
  exact thin_iff_prefixBasic (fun U ↦ Disjoint U S) (fun _ _ h ↦ Disjoint.mono_left h) s A

/-- No thinning of this reservoir forces membership in the family. -/
private def Reject (U : Set Ellentuck) (s : Finset ℕ) (A : Set ℕ) : Prop :=
  ∀ B ⊆ A, B.Infinite → ¬ interval s B ⊆ U

/-- Rejection can be made to persist through any one-point extension. Otherwise
successively choose points witnessing failure. The first chosen point in an infinite
set, together with the later choices, then forces membership. -/
private theorem Reject.extend (hA : A.Infinite) (h : Reject U s A) :
    ∃ B ⊆ A, B.Infinite ∧ ∀ i ∈ B, Reject U (insert i s) B := by
  classical
  by_contra! hn
  have next (k : ℕ) (C : Set ℕ) (hC : C.Infinite) (hCA : C ⊆ A) :
      ∃ i : ℕ, ∃ D : Set ℕ, i ∈ C ∧ k < i ∧ D ⊆ C ∧ D.Infinite ∧
        interval (insert i s) D ⊆ U := by
    obtain ⟨i, hi, hr⟩ := hn (C \ Iic k) (sdiff_subset.trans hCA) (hC.sdiff (finite_Iic _))
    unfold Reject at hr
    push Not at hr
    obtain ⟨D, hD, hd, hU⟩ := hr
    exact ⟨i, D, hi.1, lt_of_not_ge hi.2, hD.trans sdiff_subset, hd, hU⟩
  choose! pick tail hp using next
  let q : ℕ → Set ℕ := Nat.rec A tail
  have hq : ∀ k, (q k).Infinite ∧ q k ⊆ A := by
    intro k
    induction k with
    | zero => exact ⟨hA, subset_rfl⟩
    | succ k ih =>
      have hk := hp k (q k) ih.1 ih.2
      exact ⟨hk.2.2.2.1, hk.2.2.1.trans ih.2⟩
  let f (k : ℕ) := pick k (q k)
  have hf (k : ℕ) : f k ∈ q k ∧ k < f k ∧ q (k + 1) ⊆ q k ∧ (q (k + 1)).Infinite ∧
      interval (insert (f k) s) (q (k + 1)) ⊆ U := hp k (q k) (hq k).1 (hq k).2
  have haq : Antitone q := antitone_nat_of_succ_le fun k ↦ (hf k).2.2.1
  refine h (range f) (range_subset_iff.mpr fun k ↦ (hq k).2 (hf k).1)
    (infinite_iff_exists_gt.mpr fun k ↦ ⟨f k, mem_range_self _, (hf k).2.1⟩) ?_
  intro X hX
  have hex : ∃ k, f k ∈ val X := by
    obtain ⟨i, hi, his⟩ := (infinite_val X).exists_notMem_finite s.finite_toSet
    obtain ⟨k, rfl⟩ := (hX.2 hi).resolve_left his
    exact ⟨k, hi⟩
  let k := Nat.find hex
  refine (hf k).2.2.2.2 ⟨?_, ?_⟩
  · intro i hi
    rcases Finset.mem_insert.mp hi with rfl | hi
    · exact Nat.find_spec hex
    · exact hX.1 hi
  · intro i hi
    rcases hX.2 hi with his | ⟨j, rfl⟩
    · exact Or.inl (Finset.mem_insert_of_mem his)
    rcases (show k ≤ j from Nat.find_min' hex hi).eq_or_lt with rfl | hkj
    · exact Or.inl (Finset.mem_insert_self _ _)
    · exact Or.inr (haq hkj (hf j).1)

/-- Every Ellentuck-open family is completely Ramsey. -/
theorem completelyRamsey_of_isOpen (hU : IsOpen U) : CompletelyRamsey U := by
  intro s A hA
  by_cases h : Reject U s A
  · have step (k : ℕ) (t : Finset ℕ) (C : Set ℕ) (hC : C.Infinite) (hr : Reject U t C) :
        ∃ D ⊆ C, D.Infinite ∧ Reject U t D ∧ ∀ i ∈ D, Reject U (insert i t) D := by
      obtain ⟨D, hDC, hD, hd⟩ := hr.extend hC
      exact ⟨D, hDC, hD, fun E hED ↦ hr E (hED.trans hDC), hd⟩
    obtain ⟨B, hBA, hB, hf⟩ := fusion (fun _ ↦ Reject U)
      (fun _ _ _ _ hDC hr E hED ↦ hr E (hED.trans hDC)) step s A hA h
    refine ⟨B, hBA, hB, .inr (disjoint_left.mpr fun X hX hXU ↦ ?_)⟩
    obtain ⟨t, ht, htU⟩ := hU X hXU
    obtain ⟨_, _, r, htr, hr, hre⟩ := hf (val X) hX.1 hX.2 0 t ht
    exact hre _ subset_rfl ((infinite_val X).sdiff r.finite_toSet) fun Y hY ↦
      htU ⟨fun _ hi ↦ hY.1 (htr hi), hY.2.trans (union_subset hr sdiff_subset)⟩
  · unfold Reject at h
    push Not at h
    obtain ⟨B, hBA, hB, hBU⟩ := h
    exact ⟨B, hBA, hB, .inl hBU⟩

end TopologyByExample.Ellentuck
