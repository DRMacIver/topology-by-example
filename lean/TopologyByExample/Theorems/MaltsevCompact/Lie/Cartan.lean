/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.ComplexSpan
public import Mathlib.Order.Minimal
public import Mathlib.RingTheory.Noetherian.Defs

/-!
# Maximal commuting Hermitian subspaces

Every Hermitian generator lies in a maximal commuting real subspace.
A further Hermitian generator commuting with that subspace would give
a larger one unless already included.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

attribute [local instance 100] LieRing.ofAssociativeRing

/-- A maximal commuting subspace of the Hermitian generators. -/
structure Cartan (S : Closed ι) where
  /-- The real subspace. -/
  space : Submodule ℝ (Mat ι)
  le : space ≤ S.herm
  comm : ∀ A ∈ space, ∀ B ∈ space, Commute A B
  maximal : ∀ X ∈ S.herm, (∀ A ∈ space, Commute X A) → X ∈ space

namespace Cartan

variable {S : Closed ι}

theorem exists_mem {X : Mat ι} (hx : X ∈ S.herm) : ∃ T : Cartan S, X ∈ T.space := by
  let P (U : Submodule ℝ (Mat ι)) := U ≤ S.herm ∧ ∀ A ∈ U, ∀ B ∈ U, Commute A B
  let U := Submodule.span ℝ ({X} : Set (Mat ι))
  have hu : P U := by
    refine ⟨Submodule.span_le.mpr (singleton_subset_iff.mpr hx), fun A ha B hb ↦ ?_⟩
    obtain ⟨a,rfl⟩ := Submodule.mem_span_singleton.mp ha
    obtain ⟨b,rfl⟩ := Submodule.mem_span_singleton.mp hb
    exact ((Commute.refl X).smul_left a).smul_right b
  obtain ⟨T,hT,⟨ht,hc⟩,hm⟩ := exists_maximal_ge_of_wellFoundedGT P U hu
  refine ⟨⟨T,ht,hc,?_⟩,hT (Submodule.mem_span_singleton_self _)⟩
  intro Y hy he
  let V := Submodule.span ℝ ({Y} : Set (Mat ι))
  have hp : P (T ⊔ V) := by
    refine ⟨sup_le ht (Submodule.span_le.mpr (singleton_subset_iff.mpr hy)),fun A ha B hb ↦ ?_⟩
    obtain ⟨A,ha',C,hC,rfl⟩ := Submodule.mem_sup.mp ha
    obtain ⟨B,hb',D,hD,rfl⟩ := Submodule.mem_sup.mp hb
    obtain ⟨a,rfl⟩ := Submodule.mem_span_singleton.mp hC
    obtain ⟨b,rfl⟩ := Submodule.mem_span_singleton.mp hD
    exact ((hc A ha' B hb').add_right ((he A ha').symm.smul_right b)).add_left
      (((he B hb').smul_left a).add_right (((Commute.refl Y).smul_left a).smul_right b))
  exact hm hp le_sup_left (le_sup_right (a := T) (Submodule.mem_span_singleton_self Y))

variable (T : Cartan S)

theorem herm (A : T.space) : A.val.IsHermitian :=
  S.hermitian (T.le A.property)

theorem mem (A : T.space) : A.val ∈ S.cx := S.herm_mem (T.le A.property)

theorem commute (A B : T.space) : Commute A.val B.val := T.comm _ A.property _ B.property

theorem bracket_zero (A B : T.space) : ⁅A.val, B.val⁆ = (0 : Mat ι) :=
  sub_eq_zero.mpr (T.commute A B).eq

/-- A real weight on a commuting subspace. -/
abbrev Weight := T.space →ₗ[ℝ] ℝ

/-- A weight vector, allowing the zero vector. -/
structure HasWeight (α : T.Weight) (E : Mat ι) : Prop where
  mem : E ∈ S.cx
  bracket : ∀ A : T.space, ⁅A.val, E⁆ = (α A : ℂ) • E

/-- The roots are the nonzero weights occurring on the complexified Lie algebra. -/
def IsRoot (α : T.Weight) : Prop := α ≠ 0 ∧ ∃ E : Mat ι, E ≠ 0 ∧ T.HasWeight α E

end Cartan

end TopologyByExample.MaltsevCompact.Lie
