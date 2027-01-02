/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Paths.Cones

/-!
# Full selection for the bounded path test

The transversal hypothesis supplies a common depth at which each row
meets a given decreasing sequence of obstructions only finitely.
The eventual order on the scale then lets us keep a single obstruction
per word. A countable diagonal argument captures every row cofinitely.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.Alpha.Transversal.Paths

open CardinalCharacteristics

/-- Thin each row at the last depth with infinite intersection, if one exists. -/
private theorem common_depth {f : BoundingIndex → ℕ → ℕ} {s : ℕ → Set D}
    (hi : ∀ i, (s i).Infinite) (hg : ∀ i, Bounded f (s i))
    (hh : ∀ t : ℕ → Set D, (∀ i, t i ⊆ s i ∧ (t i).Infinite) →
      ∃ A, Bounded f A ∧ ∀ i, (t i ∩ A).Nonempty)
    (E : ℕ → Set D) (ha : Antitone E)
    (hu : ∀ A, Bounded f A → ∃ n, Disjoint A (E n)) :
    ∃ n, ∀ i, (s i ∩ E n).Finite := by
  classical
  have ex (i) : ∃ n, (s i ∩ E n).Finite := by
    obtain ⟨n, hn⟩ := hu _ (hg i)
    exact ⟨n, hn.inter_eq ▸ finite_empty⟩
  let k (i : ℕ) := Nat.find (ex i)
  let t i := if k i = 0 then s i else s i ∩ E (k i - 1)
  have ht (i) : t i ⊆ s i ∧ (t i).Infinite := by
    dsimp only [t]
    split
    · exact ⟨Subset.rfl, hi i⟩
    next h =>
      exact ⟨inter_subset_left, Nat.find_min (ex i) (show k i - 1 < k i by omega)⟩
  obtain ⟨A, hA, hm⟩ := hh t ht
  obtain ⟨n, hn⟩ := hu _ hA
  refine ⟨n, fun i ↦ ?_⟩
  have hle : k i ≤ n := by
    by_contra! h
    obtain ⟨d, hd, hdA⟩ := hm i
    rw [show t i = s i ∩ E (k i - 1) from ite_eq_right (show k i ≠ 0 by omega)] at hd
    exact disjoint_left.mp hn hdA (ha (show n ≤ k i - 1 by omega) hd.2)
  exact (Nat.find_spec (ex i)).subset (inter_subset_inter Subset.rfl (ha hle))

private def region (p : Word) : Set D := cone (extend p) p.1

private theorem region_word (z : Path) (n : ℕ) : region (word z n) = cone z n := by
  have he (j) (hj : j < n) : extend (word z n) j = z j := dite_eq_left hj
  ext d
  exact ⟨fun hd ↦ ⟨hd.1, fun j hj ↦ (hd.2 j hj).trans (he j hj)⟩,
    fun hd ↦ ⟨hd.1, fun j hj ↦ (hd.2 j hj).trans (he j hj).symm⟩⟩

private def excess (g : ℕ → ℕ) (U : Set D) : Set D := {d ∈ U | g d.1.1 < d.2}

/-- In a fixed region a single test covers every relevant excess set
at all sufficiently great word lengths. -/
private theorem select_test {f : BoundingIndex → ℕ → ℕ} (hf : Scale f)
    (s : ℕ → Set D) (U : Set D) :
    ∃ T : Set D, (∀ r, (s r ∩ T).Finite) ∧
      ((∀ r, (s r ∩ U).Finite) → U ⊆ T) ∧
      ∀ i, (∀ r, (s r ∩ excess (f i) U).Finite) →
        ∃ N, ∀ d ∈ excess (f i) U, N ≤ d.1.1 → d ∈ T := by
  by_cases hu : ∀ r, (s r ∩ U).Finite
  · exact ⟨U, hu, fun _ ↦ Subset.rfl, fun _ _ ↦ ⟨0, fun _ hd _ ↦ hd.1⟩⟩
  let J := {i | ∀ r, (s r ∩ excess (f i) U).Finite}
  by_cases hj : J.Nonempty
  · let j := wellFounded_lt.min J hj
    refine ⟨excess (f j) U, wellFounded_lt.min_mem J hj, fun h ↦ (hu h).elim, fun i hi ↦ ?_⟩
    have hji : j ≤ i := le_of_not_gt (wellFounded_lt.not_lt_min J (x := i) hi)
    have he : ∀ᶠ n in atTop, f j n ≤ f i n := by
      rcases hji.eq_or_lt with rfl | h
      · exact Eventually.of_forall fun _ ↦ le_rfl
      exact (hf.increasing _ _ h).mono fun _ hn ↦ hn.le
    obtain ⟨N, hN⟩ := eventually_atTop.mp he
    exact ⟨N, fun d hd hl ↦ ⟨hd.1, (hN _ hl).trans_lt hd.2⟩⟩
  exact ⟨∅, fun _ ↦ finite_empty.subset inter_subset_right, fun h ↦ (hu h).elim,
    fun i hi ↦ (hj ⟨i, hi⟩).elim⟩

/-- Remove progressively more tests from the rows. -/
private theorem diagonal (s : ℕ → Set D) (T : Word → Set D)
    (h : ∀ p r, (s r ∩ T p).Finite) :
    ∃ A, (∀ p, (A ∩ T p).Finite) ∧ ∀ r, (s r \ A).Finite := by
  obtain ⟨e, he⟩ := Countable.exists_injective_nat Word
  let U r := ⋃ p ∈ e ⁻¹' Iic r, T p
  let A := ⋃ r, s r \ U r
  refine ⟨A, fun p ↦ ?_, fun r ↦ ?_⟩
  · refine ((finite_Iio (e p)).biUnion fun r _ ↦ h p r).subset ?_
    rintro d ⟨ha, hd⟩
    obtain ⟨r, hsr, hu⟩ := mem_iUnion.mp ha
    have hr : r < e p := lt_of_not_ge fun h ↦ hu (mem_iUnion₂.mpr ⟨p, h, hd⟩)
    exact mem_iUnion₂.mpr ⟨r, hr, hsr, hd⟩
  have hh : (e ⁻¹' Iic r).Finite := (finite_Iic r).preimage he.injOn
  refine (hh.biUnion fun p _ ↦ h p r).subset fun d hd ↦ ?_
  have hm : d ∈ U r := by_contra fun h ↦ hd.2 (mem_iUnion.mpr ⟨r, hd.1, h⟩)
  obtain ⟨p, hp, hpd⟩ := mem_iUnion₂.mp hm
  exact mem_iUnion₂.mpr ⟨p, hp, hd.1, hpd⟩

private theorem finite_misses_cone {A : Set D} (ha : A.Finite) (z : Path) :
    ∃ n, Disjoint A (cone z n) := by
  obtain ⟨n, hn⟩ := (ha.image (fun d ↦ d.1.1)).bddAbove
  exact ⟨n + 1, disjoint_left.mpr fun _ hd hu ↦
    (Nat.not_succ_le_self _) (hu.1.trans (hn (mem_image_of_mem _ hd)))⟩

/-- Even for overlapping rows the bounded transversal hypothesis yields
a bounded set containing cofinitely many points of every row. -/
theorem bounded_full {f : BoundingIndex → ℕ → ℕ} (hf : Scale f) (s : ℕ → Set D)
    (hi : ∀ i, (s i).Infinite) (hg : ∀ i, Bounded f (s i))
    (hh : ∀ t : ℕ → Set D, (∀ i, t i ⊆ s i ∧ (t i).Infinite) →
      ∃ A, Bounded f A ∧ ∀ i, (t i ∩ A).Nonempty) :
    ∃ A, Bounded f A ∧ ∀ i, (s i \ A).Finite := by
  choose T hT hU hE using fun p ↦ select_test hf s (region p)
  obtain ⟨A, hA, hAcap⟩ := diagonal s T hT
  refine ⟨A, ⟨?_, ?_⟩, hAcap⟩
  · intro z hz
    obtain ⟨n, hn⟩ := common_depth hi hg hh (cone z) (cone_anti z) fun _ h ↦ h.1 z hz
    have hsub := hU (word z n) (by rwa [region_word])
    rw [region_word] at hsub
    obtain ⟨k, hk⟩ := finite_misses_cone (hA (word z n)) z
    refine ⟨max n k, disjoint_left.mpr fun d hd hc ↦ ?_⟩
    exact disjoint_left.mp hk ⟨hd, hsub (cone_anti z (le_max_left _ _) hc)⟩
      (cone_anti z (le_max_right _ _) hc)
  intro i
  let z := code f i
  let E (n : ℕ) := excess (f i) (cone z n)
  have ha : Antitone E := fun _ _ h _ hd ↦ ⟨cone_anti z h hd.1, hd.2⟩
  have hu : ∀ B, Bounded f B → ∃ n, Disjoint B (E n) := by
    intro B h
    obtain ⟨n, hn⟩ := h.2 i
    exact ⟨n, disjoint_left.mpr fun d hd hd' ↦ hd'.2.not_ge (hn d hd hd'.1)⟩
  obtain ⟨n, hn⟩ := common_depth hi hg hh E ha hu
  obtain ⟨m, hm⟩ := hE (word z n) i (by rwa [region_word])
  rw [region_word] at hm
  obtain ⟨k, hk⟩ := finite_misses_cone (hA (word z n)) z
  refine ⟨max n (max m k), fun d hd hc ↦ le_of_not_gt fun hgt ↦ ?_⟩
  have hc' := cone_anti z (le_max_right n (max m k)) hc
  exact disjoint_left.mp hk ⟨hd, hm _ ⟨cone_anti z (le_max_left n _) hc, hgt⟩
    ((le_max_left m k).trans hc'.1)⟩ (cone_anti z (le_max_right m k) hc')

end TopologyByExample.Alpha.Transversal.Paths
