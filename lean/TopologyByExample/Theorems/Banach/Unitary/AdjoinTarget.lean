/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Unitary.Adjoin
public import TopologyByExample.Theorems.Banach.Unitary.Transfer

/-!
# Controlling compressed words after adjoining a target value

Read a word from right to left. Old letters preserve the estimate
by left invariance. New letters compose it with the test estimate.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter
open scoped ComplexConjugate InnerProductSpace

namespace TopologyByExample.Banach.FreeStage

open FreeGroup hiding map_inv map_mul map_one

universe u v w z

open TopologyByExample.Banach.Unitary

variable {E : Type u} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
variable {G : Type*} [Group G]
variable {n k : ℕ} {π : Γ →* E ≃ₗᵢ[ℂ] E} {v : E} {τ : Γ →* G}

/-- Assign a value to one new generator. -/
def adjoinTarget (τ : Γ →* G) (n : ℕ) (b : G) : Γ →* G :=
  lift fun i ↦ if i = n then b else τ (of i)

theorem adjoinTarget_old (τ : Γ →* G) (b : G) {w : Γ} (h : w ∈ level n) :
    adjoinTarget τ n b w = τ w :=
  (lift_eq (g := fun i ↦ τ (of i)) (fun _ hi ↦ ite_eq_right hi.ne) h).trans
    (lift_unique τ (fun _ ↦ rfl)).symm

theorem adjoinTarget_new (τ : Γ →* G) (n : ℕ) (b : G) (i : Bool) :
    adjoinTarget τ n b (mk [(n, i)]) = cond i b b⁻¹ := by
  simp [adjoinTarget]

theorem adjoinTarget_of (τ : Γ →* G) (n : ℕ) (b : G) :
    adjoinTarget τ n b (of n) = b :=
  adjoinTarget_new τ n b true

variable [MetricSpace G] [IsIsometricSMul G G] (t : Test n π v τ k) {b : G}

theorem Test.along_control (hb : b ∈ t.U) {l : List Letter} (h : Below (n + 1) l) :
    ∃ z ∈ level n, Approximates (adjoinTarget τ n b (FreeGroup.mk l)) (t.system.along l v)
      (τ z) (π z v) := by
  induction l with
  | nil =>
    refine ⟨1, (level n).one_mem, ?_⟩
    change Approximates (adjoinTarget τ n b 1) v _ _
    simpa using Approximates.refl (1 : G) v
  | cons a l ih =>
    obtain ⟨w, hw, ha⟩ := ih (h.mono (List.subset_cons_of_subset _ (by exact fun _ h ↦ h)))
    rw [mk_cons a l, map_mul, FreeContractions.along_cons]
    have hlt : a.1 ≤ n := Nat.lt_succ_iff.mp (h a List.mem_cons_self)
    rcases hlt.eq_or_lt with he | ho
    · obtain ⟨i, d⟩ := a
      change i = n at he
      subst i
      rw [adjoinTarget_new, t.system_new]
      have h' : (cond d b b⁻¹) ∈ t.U ∨ (cond d b b⁻¹)⁻¹ ∈ t.U := by
        cases d <;> simp [hb]
      obtain ⟨z, hz, ha'⟩ := t.control _ h' w hw
      exact ⟨z, hz, ((ha.linear _ t.contract).left _).trans ha'⟩
    · refine ⟨FreeGroup.mk [a] * w, (level n).mul_mem (letter_mem ho) hw, ?_⟩
      rw [adjoinTarget_old _ _ (letter_mem ho), t.system_old ho, map_mul, map_mul]
      exact (ha.iso (π (FreeGroup.mk [a])).toLinearIsometry).left _

/-- The single step gives all three comparison properties. -/
theorem Test.comparison [CompleteSpace E] (hb : b ∈ t.U) :
    Comparison n π v τ t.system.dilation (t.system.root v)
      (adjoinTarget τ n b) t.system.root where
  target _ hw := adjoinTarget_old _ _ hw
  vectors _ hw := (t.dilation_old hw _).symm
  control w hw := by
    rw [FreeContractions.compress]
    simpa only [FreeContractions.reduced, mk_toWord] using
      t.along_control hb (l := w.toWord) hw

end TopologyByExample.Banach.FreeStage
