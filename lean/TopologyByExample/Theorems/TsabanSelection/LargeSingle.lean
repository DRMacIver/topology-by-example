/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TsabanSelection.LargeCovers

/-!
# Single selections and large open covers

Use countably many disjoint blocks to make each point occur infinitely often.
After thinning the input, the chosen members containing the point are then
infinitely many even as an unindexed family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.SelectionPrinciples

variable {X : Type} [TopologicalSpace X] {A B : Set (Set (Set X))}

omit [TopologicalSpace X] in
/-- Frequent membership ensures infinitely many distinct members when no given
candidate persists through infinitely many rows. -/
theorem infinite_of_frequent {T : Set (Set X)} {V : ℕ → Set (Set X)}
    (ht : ∀ u, ∀ᶠ n in atTop, u ∉ V n) (x : X)
    (hx : ∃ᶠ n in atTop, ∃ u ∈ T, u ∈ V n ∧ x ∈ u) :
    {u ∈ T | x ∈ u}.Infinite := by
  intro h
  obtain ⟨_, ⟨u, hu, hv, hm⟩, hn⟩ := (hx.and_eventually
    ((eventually_all_finite h).mpr fun u _ ↦ ht u)).exists
  exact hn u ⟨hu, hm⟩ hv

/-- Single selections from a thinned sequence of covers produce a large output. -/
theorem SOne.large_of_thin (h : SOne A (openCovers X)) (ha : A ⊆ openCovers X)
    {U V : ℕ → Set (Set X)} (hs : ∀ n, V n ⊆ U n) (hv : ∀ n, V n ∈ A)
    (ht : ∀ u, ∀ᶠ n in atTop, u ∉ V n) :
    ∃ u : ℕ → Set X, (∀ n, u n ∈ U n) ∧ range u ∈ largeCovers X := by
  choose w hw hc using fun i ↦ h (fun n ↦ V (Nat.pair i n)) (fun _ ↦ hv _)
  let u (n : ℕ) := w n.unpair.1 n.unpair.2
  have hm (n) : u n ∈ V n := by
    simpa only [Nat.pair_unpair] using hw n.unpair.1 n.unpair.2
  have hx (x : X) : ∃ᶠ n in atTop, x ∈ u n := by
    refine frequently_atTop.mpr fun i ↦ ?_
    obtain ⟨_, ⟨n, rfl⟩, hx⟩ := (hc i).covers x
    exact ⟨Nat.pair i n, Nat.left_le_pair _ _, by simpa only [u, Nat.unpair_pair] using hx⟩
  refine ⟨u, fun n ↦ hs n (hm n), isOpenCover_range_selection (fun n ↦ ha (hv n)) hm
    (fun x ↦ (hx x).exists), fun x ↦ infinite_of_frequent ht x ?_⟩
  exact (hx x).mono fun n hn ↦ ⟨u n, mem_range_self n, hm n, hn⟩

/-- Single selection from γ-covers into ordinary covers automatically gives large output. -/
theorem sOne_gamma_large_iff :
    SOne (gammaCovers X) (largeCovers X) ↔ SOne (gammaCovers X) (openCovers X) := by
  refine ⟨fun h ↦ h.mono subset_rfl largeCovers_subset_openCovers, fun h U hu ↦ ?_⟩
  obtain ⟨V, hs, hv, ht⟩ := thin_gamma hu
  exact h.large_of_thin (fun _ h ↦ h.1) hs hv ht

/-- Blocking the sequence reduces ordinary single selection to selections from ω-covers. -/
theorem sOne_omega_open_iff : SOne (omegaCovers X) (openCovers X) ↔ Rothberger X := by
  refine ⟨fun h U hu ↦ ?_, fun h ↦ h.mono omegaCovers_subset_openCovers subset_rfl⟩
  by_cases he : ∃ n, univ ∈ OmegaRothberger.blockFamily U n
  · obtain ⟨n, hn⟩ := he
    exact OmegaRothberger.exists_selection_of_univ_block hu hn
  obtain ⟨W, hw, hc⟩ := h _ (fun n ↦ OmegaRothberger.block_isOmega hu n (not_exists.mp he n))
  choose u hm hs he using hw
  refine OmegaRothberger.exists_selection_of_blocks hu u hm fun x ↦ ?_
  obtain ⟨_, ⟨n, rfl⟩, hx⟩ := hc.covers x
  rw [he n] at hx
  obtain ⟨k, _, hk⟩ := mem_iUnion₂.mp hx
  exact ⟨n, k, hk⟩

/-- From Λ or Ω to ordinary or large covers, single selection is Rothberger selection. -/
theorem sOne_large_iff [LindelofSpace X] (hl : omegaCovers X ⊆ A)
    (hu : A ⊆ largeCovers X) (hb : largeCovers X ⊆ B) (ho : B ⊆ openCovers X) :
    SOne A B ↔ Rothberger X := by
  refine ⟨fun h ↦ sOne_omega_open_iff.mp (h.mono hl ho), fun h U hU ↦ ?_⟩
  obtain ⟨V, hs, hv, ht⟩ := thin_large fun n ↦ hu (hU n)
  obtain ⟨u, hm, he⟩ := h.large_of_thin subset_rfl hs (fun n ↦ (hv n).1) ht
  exact ⟨u, hm, hb he⟩

end TopologyByExample.SelectionPrinciples
