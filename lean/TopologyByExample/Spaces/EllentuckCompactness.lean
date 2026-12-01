/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Ellentuck
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Order.Interval.Set.Infinite

/-!
# Compactness obstructions in the Ellentuck topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.Ellentuck

/-- Requiring membership of one natural number is an open condition. -/
theorem isOpen_mem (k : ℕ) : IsOpen {B : Ellentuck | k ∈ val B} := by
  intro B hB
  exact ⟨{k}, by simpa using (singleton_subset_iff.mpr hB), fun C hC ↦ hC.1 (by simp)⟩

/-- A nonempty basic set is not countably compact. -/
theorem not_isCountablyCompact_basic {s : Finset ℕ} {A : Set ℕ} (hne : (basic s A).Nonempty) :
    ¬ IsCountablyCompact (basic s A) := by
  classical
  intro hc
  let U : ℕ → Set Ellentuck := fun k ↦ {B | k ∉ s ∧ k ∈ val B}
  have hUo (k : ℕ) : IsOpen (U k) := by
    by_cases hk : k ∈ s
    · have he : U k = ∅ := by ext B; simp [U, hk]
      rw [he]; exact isOpen_empty
    · simpa [U, hk] using isOpen_mem k
  have hcover : basic s A ⊆ ⋃ k, U k := by
    intro B _
    obtain ⟨k, hkB, hks⟩ := (infinite_val B).exists_notMem_finite s.finite_toSet
    exact mem_iUnion.mpr ⟨k, hks, hkB⟩
  obtain ⟨t, ht⟩ := hc.elim_finite_subcover hUo hcover
  obtain ⟨B, hsB, hBA⟩ := hne
  let C : Ellentuck := ⟨val B \ ((t \ s : Finset ℕ) : Set ℕ),
    (infinite_val B).sdiff (t \ s).finite_toSet⟩
  have hC : C ∈ basic s A := by
    refine ⟨fun k hk ↦ ⟨hsB hk, ?_⟩, sdiff_subset.trans hBA⟩
    intro h
    exact (Finset.mem_sdiff.mp h).2 hk
  obtain ⟨k, hkt, hku⟩ := mem_iUnion₂.mp (ht hC)
  exact hku.2.2 (Finset.mem_sdiff.mpr ⟨hkt, hku.1⟩)

/-- The Ellentuck space is not countably compact. -/
theorem not_countablyCompactSpace : ¬ CountablyCompactSpace Ellentuck := by
  intro h
  have he : basic ∅ (univ : Set ℕ) = (univ : Set Ellentuck) := by
    ext B; simp [basic]
  apply not_isCountablyCompact_basic (s := ∅) (A := univ)
    ⟨whole, by simp [basic]⟩
  rw [he]
  exact h.isCountablyCompact_univ

/-- No point has a compact neighborhood. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace Ellentuck := by
  intro h
  obtain ⟨K, hK, hKB⟩ := h.exists_compact_mem_nhds whole
  obtain ⟨s, hs, hsK⟩ := (hasBasis whole).mem_iff.mp hKB
  exact not_isCountablyCompact_basic ⟨whole, hs, subset_rfl⟩
    (hK.of_isClosed_subset (isClosed_basic _ _) hsK).isCountablyCompact

/-- The least element of an infinite set. -/
noncomputable def minimum (B : Ellentuck) : ℕ := by
  classical
  exact Nat.find (infinite_val B).nonempty

/-- The least element belongs to its set. -/
theorem minimum_mem (B : Ellentuck) : minimum B ∈ val B := by
  classical
  exact Nat.find_spec _

/-- Every member is at least the least element. -/
theorem minimum_le {B : Ellentuck} {n : ℕ} (hn : n ∈ val B) : minimum B ≤ n := by
  classical
  exact Nat.find_min' _ hn

/-- The minimum is constant on the neighborhood that retains it. -/
theorem minimum_eq_of_mem_basic {B C : Ellentuck}
    (h : C ∈ basic {minimum B} (val B)) : minimum C = minimum B :=
  le_antisymm (minimum_le (h.1 (by simp))) (minimum_le (h.2 (minimum_mem C)))

/-- The least-element function is a continuous real-valued map. -/
noncomputable def minimumFunction : C(Ellentuck, ℝ) where
  toFun B := minimum B
  continuous_toFun := by
    apply continuous_def.mpr
    intro U _ B hB
    refine ⟨{minimum B}, by simpa using (singleton_subset_iff.mpr (minimum_mem B)), ?_⟩
    intro C hC
    change (minimum C : ℝ) ∈ U
    rw [minimum_eq_of_mem_basic hC]
    exact hB

/-- An infinite tail of the natural numbers. -/
def tail (n : ℕ) : Ellentuck := ⟨Ici n, Set.Ici_infinite n⟩

/-- The least element of a tail is its endpoint. -/
theorem minimum_tail (n : ℕ) : minimum (tail n) = n :=
  le_antisymm (minimum_le (B := tail n) (mem_Ici.mpr le_rfl)) (minimum_mem (tail n))

/-- The least-element function is unbounded, so the space is not pseudocompact. -/
theorem not_pseudocompactSpace : ¬ PseudocompactSpace Ellentuck := by
  intro h
  obtain ⟨M, hM⟩ := (h.bddAbove_and_bddBelow_range minimumFunction).1
  obtain ⟨n, hn⟩ := exists_nat_gt M
  have hm := hM (mem_range_self (tail n))
  change (minimum (tail n) : ℝ) ≤ M at hm
  rw [minimum_tail] at hm
  exact (not_le_of_gt hn) hm

end TopologyByExample.Ellentuck
