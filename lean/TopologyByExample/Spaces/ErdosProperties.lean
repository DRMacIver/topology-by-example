/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin031
public import TopologyByExample.Theorems.SparseTwin022

/-!
# `TopologyByExample.Spaces.ErdosProperties`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.ErdosCardinality
section _Consolidated_001

/-!
# Cardinality of Erdős space

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Cardinal Topology
open scoped lp
namespace TopologyByExample.ErdosSpace

/-- Binary sequences encoded by geometrically decreasing rational coordinates. -/
def binaryPoint (b : ℕ → Bool) : ErdosSpace := by
  let q : ℕ → ℚ := fun n ↦ if b n then (1 / 2 : ℚ) ^ n else 0
  have hq : ∀ n, ‖q n‖ ≤ (1 / 2 : ℝ) ^ n := by
    intro n
    dsimp [q]
    split_ifs
    · rw [← Rat.norm_cast_real]
      norm_num [norm_pow]
    · simp only [norm_zero]; positivity
  exact ⟨⟨fun n ↦ (q n : ℝ), memℓp_of_geometric_bound q hq⟩, fun n ↦ ⟨q n, rfl⟩⟩

@[simp] theorem binaryPoint_apply (b : ℕ → Bool) (n : ℕ) :
    inclusion (binaryPoint b) n = if b n then (1 / 2 : ℝ) ^ n else 0 := by
  dsimp [binaryPoint, inclusion]
  split_ifs <;> simp_all

/-- Distinct binary sequences give distinct points. -/
theorem binaryPoint_injective : Function.Injective binaryPoint := by
  intro b c h
  funext n
  have he := congrArg (fun x : ErdosSpace ↦ inclusion x n) h
  simp only [binaryPoint_apply] at he
  cases hb : b n <;> cases hc : c n
  · rfl
  · have he' : (0 : ℝ) = (1 / 2 : ℝ) ^ n := by simpa [hb, hc] using he
    exact False.elim ((pow_ne_zero n (by norm_num : (1 / 2 : ℝ) ≠ 0)) he'.symm)
  · simp [hb, hc] at he
  · rfl

/-- Erdős space has cardinality continuum. -/
theorem cardinalityContinuum : CardinalityContinuum ErdosSpace := by
  apply le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0
  have h := Cardinal.mk_le_of_injective binaryPoint_injective
  simpa only [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat,
    Cardinal.lift_ofNat, Cardinal.lift_aleph0, Cardinal.two_power_aleph0] using h

end TopologyByExample.ErdosSpace

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.ErdosProperties
section _Consolidated_002

/-!
# Chart properties of Erdős space

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.ErdosSpace

/-- Erdős space has no isolated point. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint ErdosSpace := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  exact not_isOpen_singleton x hx

/-- Erdős space fails to be of second category. -/
theorem not_secondCategory : ¬¬IsMeagre (univ : Set ErdosSpace) :=
  not_not_intro isMeagre_univ

end TopologyByExample.ErdosSpace

end
end _Consolidated_002
