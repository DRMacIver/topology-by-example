/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedCantorFusionStep

/-!
# The limit of relative Cantor fusion

The closure of all finite markers is perfect, contains the original reserve,
and retains every avoidance and saturation-gap requirement. All assertions
are proved from the verified finite-stage invariants.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.Conj5Cantor

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-- All requirements survive in the closure of the markers of a fusion trajectory. -/
theorem exists_fusionLimit {D T : Set X} {obstacle : ℕ → Set X}
    {relations : ℕ → Set (X × X)} {target : ℕ → ℕ} {window : ℕ → Set X}
    (hTc : IsCompact T) (hTB : ∀ i, T ∩ obstacle i ⊆ D)
    (s : ∀ n, FusionState D T obstacle n)
    (hs : ∀ n, FusionStep D T relations obstacle target window n (s n) (s (n + 1))) :
    ∃ P : Set X, IsCompact P ∧ Perfect P ∧ T ⊆ P ∧ P ⊆ (s 0).region ∧
      P ⊆ closure (D ∩ P) ∧
      (∀ i, ∀ x ∈ P, ∀ y ∈ P, (x, y) ∈ relations i → x = y) ∧
      (∀ i, P ∩ obstacle i ⊆ D) ∧
      ∀ n, ∃ W : Set X, IsOpen W ∧ W.Nonempty ∧ closure W ⊆ window n ∧
        Disjoint (relationImage (relations (target n)) (closure W)) P := by
  let Q : Set X := ⋃ n, (↑(s n).marker : Set X)
  let P := closure Q
  have hmono : Monotone (fun n ↦ (s n).marker) :=
    monotone_nat_of_le_succ fun n ↦ (hs n).marker_mono
  have hanti : Antitone (fun n ↦ (s n).region) :=
    antitone_nat_of_succ_le fun n ↦ subset_closure.trans (hs n).region_subset
  have hQP (n : ℕ) : (↑(s n).marker : Set X) ⊆ P := by
    intro x hx
    exact subset_closure (mem_iUnion.mpr ⟨n, hx⟩)
  have hQU (n : ℕ) : Q ⊆ (s n).region := by
    intro x hx
    obtain ⟨m, hm⟩ := mem_iUnion.mp hx
    rcases le_total m n with hmn | hnm
    · exact (s n).reserve_subset (Or.inr (hmono hmn hm))
    · exact hanti hnm ((s m).reserve_subset (Or.inr hm))
  have hPU (n : ℕ) : P ⊆ closure (s n).region := closure_mono (hQU n)
  have hdecay {n m : ℕ} (h : n ≤ m) :
      1 / (m + 1 : ℝ) ≤ 1 / (n + 1 : ℝ) := by
    apply one_div_le_one_div_of_le (by positivity)
    exact_mod_cast Nat.add_le_add_right h 1
  have hTP : T ⊆ P := by
    intro x hx
    apply Metric.mem_closure_iff.mpr
    intro ε hε
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    obtain ⟨a, ha, _, hxa⟩ := (hs n).approximates x (Or.inl hx)
    exact ⟨a, mem_iUnion.mpr ⟨n + 1, ha⟩, hxa.trans hn⟩
  have hQperfect : Preperfect Q := by
    apply preperfect_iff_nhds.mpr
    intro x hx U hU
    obtain ⟨k, hk⟩ := mem_iUnion.mp hx
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hU
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    let n := max N k
    have hxn : x ∈ T ∪ (↑(s n).marker : Set X) :=
      Or.inr (hmono (le_max_right N k) hk)
    obtain ⟨a, ha, hafresh, hxa⟩ := (hs n).approximates x hxn
    refine ⟨a, ⟨hball ?_, mem_iUnion.mpr ⟨n + 1, ha⟩⟩, ?_⟩
    · rw [mem_ball, dist_comm]
      exact hxa.trans_le (hdecay (le_max_left N k)) |>.trans hN
    · intro he
      exact hafresh (he ▸ hxn)
  have hPperfect : Perfect P := hQperfect.perfect_closure
  have hPD : P ⊆ closure (D ∩ P) := by
    apply closure_mono
    intro x hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact ⟨(s n).marker_subset hn, hQP n hn⟩
  have hallowed : ∀ n, ∀ i : Fin n, (s n).allowed i = (s i).marker := by
    intro n
    induction n with
    | zero => exact fun i ↦ Fin.elim0 i
    | succ n ih =>
      intro i
      refine Fin.lastCases ?_ (fun j ↦ ?_) i
      · exact (hs n).allowed_new
      · exact ((hs n).allowed_old j).trans (ih j)
  refine ⟨P, hPperfect.isClosed.isCompact, hPperfect, hTP,
    (hPU 1).trans (hs 0).region_subset, hPD, ?_, ?_, ?_⟩
  · intro i x hx y hy hxy
    by_contra hne
    have hd : 0 < dist x y := dist_pos.mpr hne
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hd
    let n := max i N
    exact disjoint_left.mp ((hs n).square i (le_max_left i N))
      ⟨hPU (n + 1) hx, hPU (n + 1) hy⟩
      ⟨hxy, ((hdecay (le_max_right i N)).trans_lt hN).le⟩
  · intro i x hx
    have hc : x ∈ closure (T ∪ (↑(s i).marker : Set X)) := by
      apply Metric.mem_closure_iff.mpr
      intro ε hε
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
      let n := max i N
      let j : Fin (n + 1) := ⟨i, by dsimp [n]; omega⟩
      have hm := (hs n).localizes j ⟨hPU (n + 1) hx.1, hx.2⟩
      rw [hallowed] at hm
      obtain ⟨a, ha, hxa⟩ := mem_thickening_iff.mp hm
      exact ⟨a, ha, hxa.trans_le (hdecay (le_max_right i N)) |>.trans hN⟩
    rw [(hTc.isClosed.union (s i).marker.finite_toSet.isClosed).closure_eq] at hc
    exact hc.elim (fun ht ↦ hTB i ⟨ht, hx.2⟩) (fun h ↦ (s i).marker_subset h)
  · intro n
    obtain ⟨W, hWo, hWn, hWV, hWP⟩ := (hs n).gap
    exact ⟨W, hWo, hWn, hWV, hWP.mono_right (hPU (n + 1))⟩

end TopologyByExample.Conj5Cantor
