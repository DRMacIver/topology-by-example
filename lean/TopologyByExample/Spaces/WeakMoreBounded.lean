/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakProductReal
public import Mathlib.Analysis.Convex.Contractible

/-!
# The additive group of bounded sequences with the product subspace topology

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

/-- Real sequences with a common bound on all coordinates. -/
def bounded : Submodule ℝ (ℕ → ℝ) where
  carrier := {x | ∃ a : ℝ, ∀ i, |x i| ≤ a}
  zero_mem' := ⟨0, by simp⟩
  add_mem' := by
    rintro x y ⟨a, ha⟩ ⟨b, hb⟩
    exact ⟨a + b, fun i ↦ (abs_add_le _ _).trans (add_le_add (ha i) (hb i))⟩
  smul_mem' := by
    rintro c x ⟨a, ha⟩
    refine ⟨|c| * a, fun i ↦ ?_⟩
    rw [Pi.smul_apply, smul_eq_mul, abs_mul]
    exact mul_le_mul_of_nonneg_left (ha i) (abs_nonneg _)

/-- Bounded real sequences, using multiplicative notation for addition. -/
def Sequences := Multiplicative bounded

instance : TopologicalSpace Sequences := inferInstanceAs (TopologicalSpace bounded)

instance : CommGroup Sequences := inferInstanceAs (CommGroup (Multiplicative bounded))

instance : Nontrivial Sequences := by
  let p : bounded := ⟨fun _ ↦ 1, 1, by simp⟩
  have hn : p ≠ 0 := fun h ↦ one_ne_zero (congrArg (fun y : bounded ↦ y.val 0) h)
  exact ⟨p, 1, hn⟩

instance : IsTopologicalGroup Sequences :=
  inferInstanceAs (IsTopologicalGroup (Multiplicative bounded))

instance : MetrizableSpace Sequences := by
  change MetrizableSpace ↥(bounded : Set (ℕ → ℝ))
  exact IsEmbedding.subtypeVal.metrizableSpace

instance : SeparableSpace Sequences := by
  change SeparableSpace ↥(bounded : Set (ℕ → ℝ))
  infer_instance

instance : ContractibleSpace Sequences := inferInstanceAs (ContractibleSpace bounded)

instance : SigmaCompactSpace Sequences := by
  change SigmaCompactSpace ↥(bounded : Set (ℕ → ℝ))
  apply isSigmaCompact_iff_sigmaCompactSpace.mp
  refine ⟨fun n : ℕ ↦ univ.pi (fun _ ↦ Icc (-(n : ℝ)) n),
    fun n ↦ isCompact_univ_pi fun _ ↦ isCompact_Icc, ?_⟩
  ext x
  constructor
  · intro h
    obtain ⟨n, hn⟩ := mem_iUnion.mp h
    exact ⟨n, fun i ↦ abs_le.mpr (hn i (mem_univ _))⟩
  rintro ⟨a, ha⟩
  obtain ⟨n, hn⟩ := exists_nat_ge a
  exact mem_iUnion.mpr ⟨n, fun i _ ↦ abs_le.mp ((ha i).trans hn)⟩

end TopologyByExample.WeakProduct.Switch
