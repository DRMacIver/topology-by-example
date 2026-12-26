/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Inherited

/-!
# Varying the domain of a test

Definability of the spaces of rows and finite families as the
height varies in a recursion.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

/-- Extensionality using quantifiers over the ground model. -/
theorem equal_ground (hx : X ∈ V) (hy : Y ∈ V) :
    (∀ z ∈ V, z ∈ X ↔ z ∈ Y) ↔ X = Y :=
  ⟨fun h ↦ ZFSet.ext fun _ ↦ ⟨fun hz ↦ (h _ (trans hx hz)).mp hz,
    fun hz ↦ (h _ (trans hy hz)).mpr hz⟩, by rintro rfl _ _; rfl⟩

/-- The graph of the finite-subset operation. -/
theorem def_fin : Definable2 V (fun y x ↦ y = b3FinSubsetsIn V x) := by
  have h : DefinablePred V (fun ρ ↦ ∀ w ∈ V, w ∈ ρ 0 ↔ w ⊆ ρ 1 ∧ IsFiniteIn V w) := by
    zfdef [definable1_isFiniteIn (M := V)]
  refine h.of_iff fun ρ hv ↦ ?_
  beta_reduce
  rw [← equal_ground (hv 0) (b3FinSubsetsIn_mem (hv 1))]
  exact forall_congr' fun w ↦ forall_congr' fun hw ↦ by rw [mem_b3FinSubsetsIn (hv 1),
    and_iff_right hw]

/-- The graph of the function-space operation. -/
theorem def_funcs : Definable3 V (fun z x y ↦ z = funsIn V x y) := by
  have h : DefinablePred V (fun ρ ↦ ∀ w ∈ V, w ∈ ρ 0 ↔ ZFSet.IsFunc (ρ 1) (ρ 2) w) := by
    zfdef
  refine h.of_iff fun ρ hv ↦ ?_
  beta_reduce
  rw [← equal_ground (hv 0) (funsIn_mem (hv 1) (hv 2))]
  exact forall_congr' fun w ↦ forall_congr' fun hw ↦ by rw [mem_funsIn (hv 1) (hv 2),
    and_iff_right hw]

/-- The level exists also at arbitrary ground indices. -/
theorem level_at (ha : α ∈ V) : level D.T α ∈ V :=
  sep_mem_of_definable (by zfdef) D.tree

/-- The level as a function of its height. -/
theorem def_level : Definable2 V (fun z α ↦ z = level D.T α) := by
  have ht := D.tree
  have h : DefinablePred V (fun ρ ↦ ∀ w ∈ V, w ∈ ρ 0 ↔ w ∈ D.T ∧ dom w = ρ 1) := by
    zfdef
  refine h.of_iff fun ρ hv ↦ ?_
  beta_reduce
  rw [← equal_ground (hv 0) (D.level_at (hv 1))]
  simp only [level, ZFSet.mem_sep]

/-- The space of rows at arbitrary ground indices. -/
theorem rows_at (ha : α ∈ V) : D.rows α ∈ V := funsIn_mem (D.level_at ha) D.names

/-- The row space as a function of the height. -/
theorem def_rows : Definable2 V (fun z α ↦ z = D.rows α) := by
  have hy := D.names
  unfold rows tuples
  zfdef [D.def_level, def_funcs (V := V)]
  exact fun _ h ↦ D.level_at h

end Chart

end TopologyByExample.Forcing.LevelSelection
