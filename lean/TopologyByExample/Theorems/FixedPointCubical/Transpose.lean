/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Pairing
import Mathlib.LinearAlgebra.Dual.Lemmas

/-!
# A consistency test for equations on faces

An equation asking that a face array be the curl of values on
specified edges has only the obstructions given by dual cocycles.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Steps

variable {α : Type*} [Fintype α]

/-- Values supported on the marked edges. -/
def Supported (e : Marks α) (f : VectorBits α) : Prop :=
  ∀ i x, ¬e i x → f i x = 0

open Classical in
/-- Elementary test array. -/
def unitArray (i : Axis) (x : α) : VectorBits α :=
  fun j y ↦ if i = j then if x = y then 1 else 0 else 0

theorem pair_unit (f : VectorBits α) (i : Axis) (x : α) :
    pair f (unitArray i x) = f i x := by
  classical
  simp only [pair, scalar, unitArray, mul_ite, mul_one, mul_zero]
  rw [Finset.sum_eq_single i]
  · simp
  · intro j _ h
    simp [Ne.symm h]
  · simp

private theorem decompose (f : VectorBits α) :
    f = ∑ i, ∑ x, f i x • unitArray i x := by
  classical
  ext j y
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, unitArray, mul_ite, mul_one, mul_zero]
  rw [Finset.sum_eq_single j]
  · simp
  · intro i _ h
    simp [h]
  · simp

private theorem represent (φ : Module.Dual Bit (VectorBits α)) :
    ∃ z : VectorBits α, ∀ f, φ f = pair z f := by
  refine ⟨fun i x ↦ φ (unitArray i x), fun f ↦ ?_⟩
  conv_lhs => rw [decompose f]
  simp only [map_sum, map_smul, smul_eq_mul, pair, scalar, mul_comm]

variable (s : Steps α)

private def curls (e : Marks α) : Submodule Bit (VectorBits α) where
  carrier := {F | ∃ f, Supported e f ∧ curl s f = F}
  zero_mem' := by
    refine ⟨0, fun _ _ _ ↦ rfl, ?_⟩
    ext i x
    simp only [curl, diff, Pi.zero_apply, add_zero]
  add_mem' := by
    rintro _ _ ⟨f, hf, rfl⟩ ⟨g, hg, rfl⟩
    exact ⟨f + g, fun i x h ↦ by simp only [Pi.add_apply, hf i x h, hg i x h, add_zero],
      s.curl_add f g⟩
  smul_mem' := by
    rintro a _ ⟨f, hf, rfl⟩
    refine ⟨a • f, fun i x h ↦ by simp only [Pi.smul_apply, hf i x h, smul_zero], ?_⟩
    ext i x
    simp only [curl, diff, Pi.smul_apply, smul_add]

theorem exists_curl {e : Marks α} {F : VectorBits α}
    (h : ∀ z, (∀ i x, e i x → curl s⁻¹ z i x = 0) → pair z F = 0) :
    ∃ f, Supported e f ∧ curl s f = F := by
  change F ∈ curls s e
  rw [← Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff]
  intro φ hφ
  obtain ⟨z, hz⟩ := represent φ
  rw [hz]
  apply h
  intro i x he
  rw [← pair_unit (curl s⁻¹ z) i x, ← pair_curl, ← hz]
  apply (Submodule.mem_dualAnnihilator ..).mp hφ
  refine ⟨unitArray i x, fun j y hxy ↦ ?_, rfl⟩
  unfold unitArray
  split
  · split
    · subst j y
      contradiction
    · rfl
  · rfl

end TopologyByExample.FixedPointIndex.Cubical.Steps
