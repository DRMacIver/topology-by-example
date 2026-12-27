/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsPoint
public import Mathlib.Logic.Equiv.Fintype

/-!
# Coordinate permutations on finite subsets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

namespace Point

variable {D : Type} {k n : ℕ}

/-- The image of a finite subset under a permutation. -/
def act (e : Equiv.Perm D) (x : Point D k n) : Point D k n :=
  ⟨x.val.map e.toEmbedding, by simpa using x.lower, by simpa using x.upper⟩

theorem mem_act (e : Equiv.Perm D) (x : Point D k n) (i : D) :
    i ∈ (act e x).val ↔ e.symm i ∈ x.val := by
  simp [act]

theorem undo (e : Equiv.Perm D) (x : Point D k n) : act e.symm (act e x) = x := by
  ext i
  simp [mem_act]

theorem continuous_act (e : Equiv.Perm D) :
    Continuous (act e : Point D k n → Point D k n) := by
  apply embedding.isInducing.continuous_iff.mpr
  refine continuous_pi fun i ↦ ?_
  have he : (fun x : Point D k n ↦ (act e x).code i) = fun x ↦ x.code (e.symm i) := by
    funext x
    simp [code, mem_act]
  exact he.symm ▸ bit (e.symm i)

/-- Every permutation induces a self-homeomorphism. -/
def perm (e : Equiv.Perm D) : Point D k n ≃ₜ Point D k n where
  toFun := act e
  invFun := act e.symm
  left_inv := undo e
  right_inv := undo e.symm
  continuous_toFun := continuous_act e
  continuous_invFun := continuous_act e.symm

theorem transitive (x y : Point D k n) (h : x.val.card = y.val.card) :
    ∃ e : Point D k n ≃ₜ Point D k n, e x = y := by
  classical
  let e : ↥x.val ≃ ↥y.val := Fintype.equivOfCardEq (by simpa using h)
  refine ⟨perm e.extendSubtype, Point.ext ?_⟩
  apply Finset.eq_of_subset_of_card_le _ (by simpa [perm, act] using h.ge)
  intro i hi
  obtain ⟨j, hj, rfl⟩ := Finset.mem_map.mp (show i ∈ x.val.map e.extendSubtype.toEmbedding from hi)
  exact e.extendSubtype_mem j hj

end Point

end TopologyByExample.FiniteLevels
