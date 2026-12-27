/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Unitary.Training
public import TopologyByExample.Theorems.Banach.Unitary.Dilation

/-!
# Adjoining a signed generator to an orbit

Send either orientation of the new edge to the test operator.
Use the old action on all other edges. The free dilation retains
the old representation on its original Hilbert space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter
open scoped ComplexConjugate InnerProductSpace

namespace TopologyByExample.Banach.FreeStage

open FreeGroup

universe u v w z

open TopologyByExample.Banach.Unitary

variable {E : Type u} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
variable {G : Type*} [Group G] [MetricSpace G]
variable {n k : ℕ} {π : Γ →* E ≃ₗᵢ[ℂ] E} {v : E} {τ : Γ →* G}

theorem mk_cons (a : Letter) (l : List Letter) : mk (a :: l) = mk [a] * mk l :=
  (mul_mk (L₁ := [a]) (L₂ := l)).symm

theorem letter_mem {a : Letter} (h : a.1 < n) : mk [a] ∈ level n := by
  apply (mk_mem_iff (by simp)).mpr
  simpa [Below] using h

theorem of_mem (n : ℕ) : of n ∈ level (n + 1) :=
  letter_mem (a := (n, true)) n.lt_succ_self

namespace Test

variable (t : Test n π v τ k)

/-- The operators to dilate simultaneously. -/
def system : FreeContractions ℕ E where
  edge a :=
    if a.1 = n then t.T.op else (π (FreeGroup.mk [a])).toLinearIsometry.toContinuousLinearMap
  norm_le a x := by
    split
    · exact t.contract x
    simp
  reverse a x y := by
    dsimp only
    split
    · exact (t.T.symm _ _).symm
    change ⟪x, π (FreeGroup.mk [(a.1, !a.2)]) y⟫_ℂ = ⟪π (FreeGroup.mk [a]) x, y⟫_ℂ
    have e : FreeGroup.mk [(a.1, !a.2)] = (FreeGroup.mk [a])⁻¹ := by rw [inv_mk]; rfl
    rw [e, _root_.map_inv, LinearIsometryEquiv.inner_map_eq_flip]
    rfl

theorem system_new (b : Bool) : t.system.edge (n, b) = t.T.op := by simp [system]

theorem system_old {a : Letter} (h : a.1 < n) (x : E) :
    t.system.edge a x = π (FreeGroup.mk [a]) x := by simp [system, h.ne]

theorem along_old {l : List Letter} (h : Below n l) (x : E) :
    t.system.along l x = π (FreeGroup.mk l) x := by
  induction l with
  | nil =>
    change x = π 1 x
    simp
  | cons a l ih =>
    rw [FreeContractions.along_cons, t.system_old (h _ List.mem_cons_self),
      ih (h.mono (List.subset_cons_of_subset _ (by exact fun _ h ↦ h))),
      mk_cons a l, _root_.map_mul]
    rfl

theorem reduced_old {w : Γ} (h : w ∈ level n) (x : E) :
    t.system.reduced w x = π w x := by
  simpa only [FreeContractions.reduced, mk_toWord] using t.along_old (l := w.toWord) h x

theorem dilation_old {w : Γ} (h : w ∈ level n) (x : E) :
    t.system.dilation w (t.system.root x) = t.system.root (π w x) := by
  rw [t.system.dilation_eq w x (by rw [t.reduced_old h, LinearIsometryEquiv.norm_map]),
    t.reduced_old h]

end Test

end TopologyByExample.Banach.FreeStage
