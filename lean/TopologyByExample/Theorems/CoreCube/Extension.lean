/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Restriction
public import TopologyByExample.Theorems.CoreCube.Support

/-!
# All symmetries of the marked construction

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube

open CoreBase

namespace Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]


/-- Act on just the first attachment. -/
def action (g : S ≃ₜ S) : Space A S T → Space A S T
  | left s => left (g s)
  | x => x

theorem continuous_action (g : S ≃ₜ S) : Continuous (action (A := A) (T := T) g) := by
  rw [continuous_def]
  intro U hU
  have h := open_iff.mp hU
  refine open_iff.mpr ⟨h.trace, h.first.preimage g.continuous, h.second, ?_,
    h.lower, h.tails⟩
  intro x hx
  have hs := h.site (action g x) hx
  cases x <;> exact hs

/-- Extend an automorphism by the identity on the complement. -/
def extend (g : S ≃ₜ S) : Space A S T ≃ₜ Space A S T where
  toFun := action g
  invFun := action g.symm
  left_inv := by rintro (_ | ⟨_, _⟩ | _ | _) <;> simp [action]
  right_inv := by rintro (_ | ⟨_, _⟩ | _ | _) <;> simp [action]
  continuous_toFun := continuous_action g
  continuous_invFun := continuous_action g.symm

theorem extend_injective : Injective (extend : (S ≃ₜ S) → (Space A S T ≃ₜ Space A S T)) := by
  intro f g he
  ext s
  exact left.inj (congrArg (fun e : Space A S T ≃ₜ Space A S T ↦ e (left s)) he)

variable [T0Space A.B] [RigidSpace T] (M : Marking A S T)

include M in
theorem extend_surjective :
    Surjective (extend : (S ≃ₜ S) → (Space A S T ≃ₜ Space A S T)) := by
  intro e
  obtain ⟨g, hg⟩ := exists_restriction closed_left.isEmbedding (maps_left M) e
  refine ⟨g, ?_⟩
  ext x
  cases x with
  | base b => exact (base_fixed M e b).symm
  | row r i => exact (row_fixed M.toChainData e r i).symm
  | left s => exact hg s
  | right t => exact (right_fixed M e t).symm

/-- All symmetries are supported on the first attachment. -/
def support (h : Marking A S T) : Support S (Space A S T) where
  inc := left
  closed := closed_left
  ext := Equiv.ofBijective extend ⟨extend_injective, extend_surjective h⟩
  act := fun _ _ ↦ rfl
  fixed := fun _ _ h' ↦ off_left_fixed h _ _ h'

end Space

end TopologyByExample.CoreCube
