/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle007
public import TopologyByExample.Theorems.GridProperties

/-!
# Regular open sets at the apex and on the rays of the Khalimsky fan

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.KhalimskyFan

private theorem even_mem {U : Set KhalimskyFan} {i n : ℕ} (he : n % 2 = 0)
    (h : ray i n ∈ closure U) : ray i n ∈ U := by
  obtain ⟨_, rfl, hm⟩ := mem_closure_iff.mp h _ (isOpen_singleton_even i n he) rfl
  exact hm

private theorem neighbours {U : Set KhalimskyFan} {i n : ℕ}
    (h : ray i n ∈ interior (closure U)) (ho : n % 2 = 1) :
    ray i (n - 1) ∈ U ∧ ray i (n + 1) ∈ U := by
  obtain ⟨a, b⟩ := (show IsOpen (interior (closure U)) from isOpen_interior).1 i n ho h
  exact ⟨even_mem (by omega) (interior_subset a), even_mem (by omega) (interior_subset b)⟩

private theorem apex {U : Set KhalimskyFan} (h : top ∈ interior (closure U)) (i : ℕ) :
    ∃ n, ray i n ∈ U := by
  obtain ⟨n, hn⟩ := (show IsOpen (interior (closure U)) from isOpen_interior).2 h i
  exact ⟨2 * n, even_mem (by omega) (interior_subset (hn _ (by omega)))⟩

/-- The basic neighbourhoods on the rays and at the apex are regular open. -/
theorem semiregular : SemiregularSpace KhalimskyFan := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds
    (fun U h ↦ (show IsRegularOpen U from h).isOpen) ?_⟩
  rintro (_ | ⟨i, n⟩) U hx hu
  · choose f hf using hu.2 hx
    refine ⟨_, isRegularOpen_interior_closure (topNbhd f),
      (isOpen_topNbhd f).subset_interior_closure (top_mem_topNbhd f), ?_⟩
    rintro (_ | ⟨j, m⟩) h
    · exact hx
    apply hf
    rcases Nat.mod_two_eq_zero_or_one m with he | ho
    · have a := even_mem he (interior_subset h)
      simp [topNbhd] at a
      omega
    have a := (neighbours h ho).1
    simp [topNbhd] at a
    omega
  rcases Nat.mod_two_eq_zero_or_one n with he | ho
  · refine ⟨_, isRegularOpen_interior_closure {ray i n},
      (isOpen_singleton_even i n he).subset_interior_closure rfl, ?_⟩
    rintro (_ | ⟨j, m⟩) h
    · obtain ⟨k, hk⟩ := apex h (i + 1)
      simp at hk
    rcases Nat.mod_two_eq_zero_or_one m with e | o
    · exact singleton_subset_iff.mpr hx (even_mem e (interior_subset h))
    have a := neighbours h o
    simp at a
    omega
  refine ⟨_, isRegularOpen_interior_closure (oddNbhd i n),
    (isOpen_oddNbhd i n ho).subset_interior_closure (Or.inr (Or.inl rfl)), ?_⟩
  rintro (_ | ⟨j, m⟩) h
  · obtain ⟨k, hk⟩ := apex h (i + 1)
    simp [oddNbhd] at hk
  rcases Nat.mod_two_eq_zero_or_one m with e | o
  · have a := even_mem e (interior_subset h)
    obtain ⟨l, r⟩ := hu.1 i n ho hx
    exact (show oddNbhd i n ⊆ U by
      rintro _ (rfl | rfl | rfl)
      · exact l
      · exact hx
      · exact r) a
  have a := neighbours h o
  simp [oddNbhd] at a
  have : j = i ∧ m = n := by omega
  exact this.1.symm ▸ this.2.symm ▸ hx

/-- No compact neighbourhood can contain a tail of every ray. -/
theorem not_weaklyLocallyCompact : ¬ WeaklyLocallyCompactSpace KhalimskyFan := by
  intro h
  obtain ⟨K, hc, hk⟩ := h.exists_compact_mem_nhds top
  obtain ⟨U, hu, ho, ht⟩ := mem_nhds_iff.mp hk
  choose f hf using ho.2 ht
  let V := topNbhd (fun i ↦ f i + 1)
  let W (i : ℕ) := V ∪ range (ray i)
  have hw (i : ℕ) : IsOpen (W i) := by
    refine (isOpen_topNbhd _).union ⟨?_, ?_⟩
    · rintro j n _ ⟨k, he⟩
      obtain ⟨rfl, rfl⟩ := ray.inj he
      exact ⟨mem_range_self _, mem_range_self _⟩
    · rintro ⟨k, hk'⟩
      cases hk'
  have cover : K ⊆ ⋃ i, W i := by
    rintro (_ | ⟨i, n⟩) _
    · exact mem_iUnion.mpr ⟨0, Or.inl (top_mem_topNbhd _)⟩
    exact mem_iUnion.mpr ⟨i, Or.inr (mem_range_self _)⟩
  obtain ⟨s, hs⟩ := hc.elim_finite_subcover W hw cover
  obtain ⟨i, hi⟩ := s.exists_nat_subset_range
  obtain ⟨j, hj, hv | ⟨k, he⟩⟩ := mem_iUnion₂.mp (hs (hu (hf i (f i) le_rfl)))
  · simp [V, topNbhd] at hv
    omega
  have hji := Finset.mem_range.mp (hi hj)
  exact (ne_of_lt hji) (ray.inj he).1

end TopologyByExample.KhalimskyFan
