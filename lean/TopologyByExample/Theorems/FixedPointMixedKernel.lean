/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointMixedRows
import Mathlib.Tactic.Ring

/-!
# The borderline dimension for mixed projections

In addition to the subspaces of dimension below m, impose the
ordinary projection condition on each proper coordinate section
of a given m-dimensional subspace. If the kernel on that subspace
contains a vector with nonzero first component, it cannot contain
a nonzero vector with zero first component. Subtracting multiples
of the latter would place a forbidden vector in one of the sections.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Module

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ}
local notation "I" => Fin m
local notation "V" => (Fin m → ℝ)
local notation "Row" => (V →L[ℝ] ℝ)
local notation "SM" => Submodule ℝ (V × V)

/-- One mixed row as a linear form on the graph coordinates. -/
@[expose] def mixedForm (i j : I) (d : Row) : (V × V) →ₗ[ℝ] ℝ where
  toFun := mixedRow i j d
  map_add' x y := by
    simp only [mixedRow, Prod.fst_add, Prod.snd_add, Pi.add_apply, map_add]
    split_ifs <;> ring
  map_smul' a x := by
    simp only [mixedRow, Prod.smul_fst, Prod.smul_snd, Pi.smul_apply, map_smul,
      smul_eq_mul, RingHom.id_apply]
    split_ifs <;> ring

private def zeroSecond (j : I) : SM :=
  LinearMap.ker ((LinearMap.proj j).comp (LinearMap.snd ℝ V V))

/-- Choose the small mixed rows simultaneously. In the presence of a
kernel vector with nonzero first component the dimension bound must
be sharp and the kernel projects injectively to the first component. -/
theorem exists_critical_mixed_rows {T : Set SM} (ht : T.Countable)
    (hdim : ∀ M ∈ T, finrank ℝ M ≤ m) {η : ℝ} (hη : 0 < η) :
    ∃ d : I → Row, (∀ i, ‖d i‖ < η) ∧
      ∀ M ∈ T, ∀ i, ∀ z ∈ M, (∀ j, j ≠ i → mixedForm i j (d j) z = 0) → z.1 ≠ 0 →
        finrank ℝ M = m ∧ ∀ v ∈ M, (∀ j, j ≠ i → mixedForm i j (d j) v = 0) →
          v.1 = 0 → v = 0 := by
  let S := T ∪ ⋃ j : I, (fun M ↦ M ⊓ zeroSecond j) '' T
  have hs : S.Countable := ht.union (countable_iUnion fun j ↦ ht.image _)
  obtain ⟨d, hd, h⟩ := exists_mixed_rows
    (hs.mono (show {N ∈ S | finrank ℝ N < m} ⊆ S from sep_subset _ _))
    (fun _ hu ↦ hu.2) hη
  refine ⟨d, hd, fun M hm i z hz hz' hn ↦ ?_⟩
  have heq : finrank ℝ M = m := (hdim _ hm).antisymm (not_lt.mp fun hlt ↦
    hn (h _ ⟨Or.inl hm, hlt⟩ i z hz hz'))
  refine ⟨heq, fun v hv hv' h₀ ↦ Prod.ext h₀ (funext fun j ↦ ?_)⟩
  change v.2 j = 0
  by_contra hj
  let N := M ⊓ zeroSecond j
  have hlt : N < M := lt_of_le_not_ge inf_le_left (fun h ↦ hj (h hv).2)
  have hN : N ∈ S := Or.inr (mem_iUnion.mpr ⟨j, M, hm, rfl⟩)
  have hr := (Submodule.finrank_lt_finrank_of_lt hlt).trans_eq heq
  let w := v.2 j • z - z.2 j • v
  have hw : w ∈ N := by
    refine ⟨M.sub_mem (M.smul_mem _ hz) (M.smul_mem _ hv), ?_⟩
    change v.2 j * z.2 j - z.2 j * v.2 j = 0
    exact sub_eq_zero.mpr (mul_comm _ _)
  have hw' (l) (hl : l ≠ i) : mixedForm i l (d l) w = 0 := by
    unfold w
    rw [map_sub, map_smul, map_smul, hz' l hl, hv' l hl, smul_zero, smul_zero, sub_zero]
  have h₁ := h N ⟨hN, hr⟩ i w hw hw'
  change v.2 j • z.1 - z.2 j • v.1 = 0 at h₁
  rw [h₀, smul_zero, sub_zero] at h₁
  exact smul_ne_zero hj hn h₁

end TopologyByExample.FixedPointIndex
