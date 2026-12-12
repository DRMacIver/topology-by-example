/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2150.Section2WP

/-!
# Countable families of non-points are nowhere dense

Every point of a Simon system contains a set lying in no member of a given countable family of
free ultrafilters that are not points (Simon's Lemmas 2.3–2.5). Consequently such a family is
nowhere dense in the closure of the points.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2150

open LinkedFilters

namespace SimonSystem

variable (S : SimonSystem)

/-- (P1) Each point has a set avoiding a countable family of free ultrafilters that are not
points. -/
theorem avoid_countable (C : Set (Ultrafilter ℕ)) (hC : C.Countable)
    (hCX : ∀ c ∈ C, c ∉ range S.x) (hfree : ∀ c ∈ C, (c : Filter ℕ) ≤ cofinite)
    (φ : List ℕ) : ∃ Q ∈ S.x φ, ∀ c ∈ C, Q ∉ c := by
  classical
  set n0 := φ.length with hn0
  have hW : ∀ m, ∃ W : Set ℕ, (∀ χ : List ℕ, χ.length ≤ m → W ∈ S.x χ) ∧
      ∀ d ∈ {c ∈ C | S.InCl (m + 1) c ∧ ¬ S.InCl m c}, W ∉ d := fun m ↦
    S.wp m _ (hC.mono fun _ hc ↦ hc.1) (fun d hd ↦ hd.2.1) (fun d hd ↦ hCX d hd.1)
      (fun d hd ↦ hd.2.2)
  choose W hW1 hW2 using hW
  obtain ⟨Qs, hQs1, hQs2⟩ := exists_seq_cover (D := {c ∈ C | ∀ m, ¬ S.InCl m c})
    (hC.mono (sep_subset _ _))
    (fun k Q ↦ ∀ χ : List ℕ, χ.length ≤ n0 + k + 1 → Qᶜ ∈ S.x χ) ∅
    (fun _ _ _ ↦ by rw [compl_empty]; exact univ_mem)
    (fun d hd k ↦ by
      have := hd.2 (n0 + k + 1)
      unfold InCl at this
      push Not at this
      obtain ⟨Q, hQ, hQ'⟩ := this
      exact ⟨Q, fun χ hχ ↦ S.mem_of_forall_level
        (fun ψ hψ ↦ Ultrafilter.compl_mem_iff_notMem.mpr (hQ' ψ hψ)) hχ, hQ⟩)
  let U : ℕ → Set ℕ := fun k ↦ if k = 0 then S.A φ ∩ W n0 else W (n0 + k) ∩ (Qs (k - 1))ᶜ
  have hU0 : U 0 = S.A φ ∩ W n0 := by simp [U]
  have hUk : ∀ k, k ≠ 0 → U k = W (n0 + k) ∩ (Qs (k - 1))ᶜ := fun k hk ↦ by simp [U, hk]
  have hUW : ∀ k, U k ⊆ W (n0 + k) := by
    intro k
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · rw [hU0]
      exact inter_subset_right
    · rw [hUk k (by omega)]
      exact inter_subset_left
  have hUmem : ∀ k, k ≠ 0 → ∀ χ : List ℕ, χ.length ≤ n0 + k → U k ∈ S.x χ := by
    intro k hk χ hχ
    rw [hUk k hk]
    exact inter_mem (hW1 _ χ hχ) (hQs1 (k - 1) χ (by omega))
  obtain ⟨V, hV1, hV2⟩ := S.ok4 n0 U (fun χ hχ h0 ↦ by
      rw [hU0] at h0
      have := S.eq_of_A_mem (by omega) (mem_of_superset h0 inter_subset_left)
      rw [this] at hχ
      omega)
    (fun χ i k hχ hik _ ↦ hUmem k (by omega) χ (by omega))
  have hUφ : ∀ k, U k ∈ S.x φ := by
    intro k
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · rw [hU0]
      exact inter_mem (S.mem_A φ) (hW1 n0 φ le_rfl)
    · exact hUmem k (by omega) φ (by omega)
  have hmiss : ∀ c ∈ C, ∃ k, U k ∉ c := by
    intro c hc
    by_cases h0 : S.InCl n0 c
    · refine ⟨0, fun hU ↦ hCX c hc ⟨φ, ?_⟩⟩
      rw [hU0] at hU
      exact (S.eq_of_inCl_of_A_mem h0 rfl (mem_of_superset hU inter_subset_left)).symm
    by_cases hex : ∃ m, S.InCl m c
    · have hm' := Nat.find_spec hex
      have hlt : n0 < Nat.find hex := by
        by_contra hle
        exact h0 (hm'.mono (by omega))
      obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_lt hlt
      have hnot : ¬ S.InCl (n0 + k) c := Nat.find_min hex (by omega)
      refine ⟨k, fun hU ↦ hW2 (n0 + k) c ⟨hc, hk ▸ hm', hnot⟩ (mem_of_superset hU (hUW k))⟩
    · push Not at hex
      obtain ⟨k, hk⟩ := hQs2 c ⟨hc, hex⟩
      refine ⟨k + 1, fun hU ↦ Ultrafilter.compl_notMem_iff.mpr hk ?_⟩
      rw [hUk (k + 1) (by omega)] at hU
      exact mem_of_superset hU inter_subset_right
  obtain ⟨α, hα⟩ := exists_index_avoiding hV2 hC hfree hmiss
  exact ⟨V α, hV1 φ hUφ α, hα⟩

/-- A countable family of free ultrafilters that are not points is nowhere dense. -/
theorem nd_of_countable (C : Set (Ultrafilter ℕ)) (hC : C.Countable)
    (hCX : ∀ c ∈ C, c ∉ range S.x) (hfree : ∀ c ∈ C, (c : Filter ℕ) ≤ cofinite) : S.ND C := by
  intro ψ Q0 hQ0
  obtain ⟨Q, hQ, hQc⟩ := S.avoid_countable C hC hCX hfree ψ
  exact ⟨ψ, Q0 ∩ Q, inter_subset_left, inter_mem hQ0 hQ,
    fun v hv hm ↦ hQc v hv (mem_of_superset hm inter_subset_right)⟩

end SimonSystem

end TopologyByExample.OpenProblems.Solutions.TbeOp2150
