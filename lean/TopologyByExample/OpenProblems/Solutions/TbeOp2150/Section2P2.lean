/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2150.Section2Basic

/-!
# Sparse families of points are nowhere dense

A family `C` of points of a Simon system such that, from some level on, the children of every
point lying in `C` are indexed by a set outside the index ultrafilter is nowhere dense in the
closure of the points (Simon's Lemma 2.6). The proof uses property `ok4` of the system.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2150

open LinkedFilters

namespace SimonSystem

variable (S : SimonSystem)

/-- (P2) A family of points whose children in the family are, from level `n1` on, indexed by
sets outside the index ultrafilters is nowhere dense. -/
theorem nd_of_sparse (C : Set (Ultrafilter ℕ)) (hCX : C ⊆ range S.x) (n1 : ℕ)
    (h : ∀ φ : List ℕ, n1 ≤ φ.length → {j | S.x (φ ++ [j]) ∈ C} ∉ S.y φ) : S.ND C := by
  intro φ Q hQ
  obtain ⟨φ', hφ'l, hQφ'⟩ := S.exists_level_of_mem (m := max n1 φ.length) (le_max_right _ _) hQ
  have hy : {j | S.x (φ' ++ [j]) ∈ C}ᶜ ∈ S.y φ' :=
    Ultrafilter.compl_mem_iff_notMem.mpr (h φ' (by omega))
  obtain ⟨j, hj1, hj2⟩ := Ultrafilter.nonempty_of_mem (inter_mem (S.lim φ' Q hQφ') hy)
  set φ'' := φ' ++ [j] with hφ''
  set n0 := max n1 φ.length + 1 with hn0
  have hl'' : φ''.length = n0 := by simp [φ'', hφ'l, n0]
  have hx'' : S.x φ'' ∉ C := hj2
  have hQ'' : Q ∈ S.x φ'' := hj1
  let J : List ℕ → Set ℕ := fun ψ ↦ {j | S.x (ψ ++ [j]) ∈ C}
  have hJ : ∀ ψ : List ℕ, n0 ≤ ψ.length → S.B ψ (J ψ) ∈ S.x ψ :=
    fun ψ hψ ↦ S.B_mem (h ψ (by omega))
  let U : ℕ → Set ℕ := fun k ↦ if k = 0 then Q ∩ S.B φ'' (J φ'') else
    {n | ∃ ψ : List ℕ, ψ.length = n0 + k ∧ n ∈ S.B ψ (J ψ)}
  have hU0 : U 0 = Q ∩ S.B φ'' (J φ'') := by simp [U]
  have hUk : ∀ k, k ≠ 0 → U k = {n | ∃ ψ : List ℕ, ψ.length = n0 + k ∧ n ∈ S.B ψ (J ψ)} :=
    fun k hk ↦ by simp [U, hk]
  have hUmem : ∀ k, k ≠ 0 → ∀ χ : List ℕ, χ.length ≤ n0 + k → U k ∈ S.x χ := by
    intro k hk χ hχ
    refine S.mem_of_forall_level (fun ψ hψ ↦ ?_) hχ
    rw [hUk k hk]
    exact mem_of_superset (hJ ψ (by omega)) fun n hn ↦ ⟨ψ, hψ, hn⟩
  obtain ⟨V, hV1, hV2⟩ := S.ok4 n0 U (fun χ hχ h0 ↦ by
      rw [hU0] at h0
      have := S.eq_of_A_mem (by omega)
        (mem_of_superset h0 (inter_subset_right.trans sdiff_subset))
      rw [this] at hχ
      omega)
    (fun χ i k hχ hik _ ↦ hUmem k (by omega) χ (by omega))
  have hUφ'' : ∀ k, U k ∈ S.x φ'' := by
    intro k
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · rw [hU0]
      exact inter_mem hQ'' (hJ φ'' hl''.ge)
    · exact hUmem k (by omega) φ'' (by omega)
  have hmiss : ∀ c ∈ C, ∃ k, U k ∉ c := by
    intro c hc
    obtain ⟨χ, rfl⟩ := hCX hc
    rcases le_or_gt χ.length n0 with hχ | hχ
    · refine ⟨0, fun h0 ↦ ?_⟩
      rw [hU0] at h0
      have := S.eq_of_A_mem (hχ.trans hl''.ge)
        (mem_of_superset h0 (inter_subset_right.trans sdiff_subset))
      exact hx'' (this ▸ hc)
    obtain ⟨k', hk'⟩ := Nat.exists_eq_add_of_lt hχ
    obtain ⟨ψ0, j0, hψ0, rfl⟩ := exists_eq_append_singleton hk'
    have hj0 : j0 ∈ J ψ0 := hc
    rcases Nat.eq_zero_or_pos k' with rfl | hk'0
    · refine ⟨0, fun h0 ↦ ?_⟩
      rw [hU0] at h0
      have hB := mem_of_superset h0 inter_subset_right
      have := S.eq_parent (by omega) (mem_of_superset hB sdiff_subset)
      rw [this] at hB
      exact S.B_not_mem hj0 hB
    · refine ⟨k', fun hk ↦ ?_⟩
      rw [hUk k' (by omega)] at hk
      refine S.B_not_mem hj0 (mem_of_superset (inter_mem hk (S.mem_A (ψ0 ++ [j0]))) ?_)
      rintro n ⟨⟨ψ, hψ, hnB⟩, hnA⟩
      by_cases hne : ψ = ψ0
      · exact hne ▸ hnB
      · exact absurd (S.A_child ψ0 j0 hnA)
          (Set.disjoint_left.mp (S.A_disjoint ψ ψ0 (by omega) hne) hnB.1)
  have hCc : C.Countable := (countable_range S.x).mono hCX
  have hfree : ∀ c ∈ C, (c : Filter ℕ) ≤ cofinite := by
    intro c hc
    obtain ⟨χ, rfl⟩ := hCX hc
    exact S.x_free χ
  obtain ⟨α, hα⟩ := exists_index_avoiding hV2 hCc hfree hmiss
  refine ⟨φ'', U 0 ∩ V α, ?_, inter_mem (hUφ'' 0) (hV1 φ'' hUφ'' α),
    fun v hv hmem ↦ hα v hv (mem_of_superset hmem inter_subset_right)⟩
  rw [hU0]
  exact inter_subset_left.trans inter_subset_left

end SimonSystem

end TopologyByExample.OpenProblems.Solutions.TbeOp2150
