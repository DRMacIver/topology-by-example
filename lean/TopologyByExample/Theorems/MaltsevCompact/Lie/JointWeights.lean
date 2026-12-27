/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.TracePair
import Mathlib.Analysis.InnerProductSpace.Spectrum

/-!
# Finite roots and the centralizer test

Joint eigenvalues give real-linear forms on the commuting subspace.
Orthogonality gives finiteness of the roots. An element killed by all
roots acts trivially on each joint eigenspace and thus commutes with
the entire complexified Lie algebra.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

attribute [local instance 100] LieRing.ofAssociativeRing

attribute [local instance] tracePair

namespace Cartan

variable {S : Closed ι} {T : Cartan S}

theorem joint_weight {χ : T.space → ℂ} {E : S.cx} (h : E ∈ T.joint χ) :
    ∃ α : T.Weight, T.HasWeight α E.val := by
  by_cases he : E = 0
  · subst E
    exact ⟨0, S.cx.zero_mem, fun A ↦ by simp⟩
  have hn : E.val ≠ 0 := fun e ↦ he (Subtype.ext e)
  have hm (A : T.space) : E ∈ Module.End.eigenspace (T.ad A) (χ A) :=
    (Submodule.mem_iInf _).mp h A
  have hv (A : T.space) : ⁅A.val, E.val⁆ = χ A • E.val :=
    congrArg Subtype.val (Module.End.mem_eigenspace_iff.mp (hm A))
  have hr (A : T.space) : ((χ A).re : ℂ) = χ A :=
    RCLike.conj_eq_iff_re.mp <| LinearMap.IsSymmetric.conj_eigenvalue_eq_self
      (T := T.ad A) (T.symmetric A)
      (Module.End.hasEigenvalue_of_hasEigenvector ⟨hm A, he⟩)
  have h₁ (A B : T.space) : χ (A + B) = χ A + χ B := by
    apply smul_left_injective ℂ hn
    dsimp only
    rw [← hv, add_smul,← hv,← hv, Submodule.coe_add, add_lie]
  have h₂ (z : ℝ) (A : T.space) : χ (z • A) = z * χ A := by
    apply smul_left_injective ℂ hn
    dsimp only
    rw [← hv,← smul_smul,← hv, Submodule.coe_smul_of_tower, real_smul, smul_lie]
  let α : T.Weight :=
    { toFun A := (χ A).re
      map_add' A B := by rw [h₁, Complex.add_re]
      map_smul' z A := by rw [h₂, Complex.re_ofReal_mul]; rfl }
  refine ⟨α, E.property, fun A ↦ ?_⟩
  change _ = ((χ A).re : ℂ) • E.val
  rw [hr, hv]

theorem commute_of_weights {A : Mat ι}
    (h : ∀ α : T.Weight, ∀ E : Mat ι, E ≠ 0 → T.HasWeight α E → Commute A E)
    {X : Mat ι} (hx : X ∈ S.cx) : Commute A X := by
  let V : Submodule ℂ S.cx :=
    { carrier := {E | Commute A E.val}
      zero_mem' := Commute.zero_right _
      add_mem' := fun he hf ↦ Commute.add_right he hf
      smul_mem' := fun z _ he ↦ Commute.smul_right he z }
  have hk : ⨆ χ, T.joint χ ≤ V := by
    refine iSup_le fun χ E he ↦ ?_
    obtain ⟨α, hα⟩ := joint_weight he
    by_cases hn : E.val = 0
    · change Commute A E.val
      rw [hn]
      exact Commute.zero_right _
    exact h α _ hn hα
  rw [T.joint_top] at hk
  exact hk (show (⟨X, hx⟩ : S.cx) ∈ ⊤ from Submodule.mem_top)

theorem commute_of_roots {Z : T.space} (h : ∀ α : T.Weight, T.IsRoot α → α Z = 0)
    {X : Mat ι} (hx : X ∈ S.cx) : Commute Z.val X := by
  refine commute_of_weights (T := T) (fun α E hn hα ↦ ?_) hx
  have hz : α Z = 0 := by
    by_cases ha : α = 0
    · rw [ha, LinearMap.zero_apply]
    · exact h α (hα.root ha hn)
  apply sub_eq_zero.mp
  rw [← Ring.lie_def, hα.bracket, hz, Complex.ofReal_zero, zero_smul]

theorem finite_roots (T : Cartan S) : Set.Finite {α : T.Weight | T.IsRoot α} := by
  let I := {α : T.Weight // T.IsRoot α}
  choose f hn hf using fun i : I ↦ i.property.2
  let E : I → S.cx := fun i ↦ ⟨f i, (hf i).mem⟩
  have hu : ∀ i, E i ≠ 0 := fun i e ↦ hn i (congrArg Subtype.val e)
  have ho : Pairwise fun i j ↦ inner ℂ (E i) (E j) = 0 := by
    intro i j hij
    obtain ⟨A, hA⟩ : ∃ A, i.val A ≠ j.val A :=
      Classical.byContradiction fun h ↦ hij (Subtype.ext (LinearMap.ext fun A ↦
        not_not.mp (not_exists.mp h A)))
    have hv (k : I) : E k ∈ Module.End.eigenspace (T.ad A) (k.val A : ℂ) :=
      Module.End.mem_eigenspace_iff.mpr (Subtype.ext ((hf k).bracket A))
    exact (LinearMap.IsSymmetric.orthogonalFamily_eigenspaces (T := T.ad A)
      (T.symmetric A)).pairwise
      (Complex.ofReal_injective.ne hA.symm) (hv j) _ (hv i)
  exact (linearIndependent_of_ne_zero_of_inner_eq_zero hu ho).finite

end Cartan

end TopologyByExample.MaltsevCompact.Lie
