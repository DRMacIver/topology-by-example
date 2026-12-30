/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ProjectiveParity.Category
public import TopologyByExample.Spaces.ProjectiveParity.Movement
public import TopologyByExample.Spaces.ProjectiveParity.Size

/-!
# The parity sum under diamond

This example has Lindelöf squares on all subspaces and a
non-Lindelöf cube. It is rigid even on all crowded subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveParity

open SuslinLine

open ProjectiveFree ProjectiveTree OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

namespace Family

variable (P : Family)

/-- The sum has no isolated points. -/
theorem crowded (x : P.SumSpace) : ¬ IsOpen {x} := by
  rintro ho
  obtain ⟨i,y⟩ := x
  have he : P.incl i ⁻¹' {⟨i,y⟩} = {y} :=
    Set.ext fun _ ↦ (P.open_incl i).injective.eq_iff
  have hu := ho.preimage (P.open_incl i).continuous
  rw [he] at hu
  exact uncountable_open (P.part i) hu (singleton_nonempty y) (countable_singleton y)

/-- In particular the sum itself is rigid. -/
theorem rigid : RigidSpace P.SumSpace := by
  let e := Homeomorph.Set.univ P.SumSpace
  refine (Homeomorph.rigidSpace_iff e).mp (P.rigid_subspace univ fun x hx ↦ ?_)
  exact P.crowded (e x) (image_singleton ▸ e.isOpenMap _ hx)

end Family

/-- Different summands contain different points. -/
instance (P : Family) : Nontrivial P.SumSpace := by
  obtain ⟨x⟩ := (inferInstance : Nonempty (P.X 0))
  obtain ⟨y⟩ := (inferInstance : Nonempty (P.X 1))
  exact ⟨P.incl 0 x, P.incl 1 y, fun h ↦
    (by decide : (0 : Fin 3) ≠ 1) (congrArg Sigma.fst h)⟩

/-- The three-fold sum supplied by diamond. -/
abbrev Space (h : OrdinalCombinatorics.Diamond) := (family h).SumSpace

/-- Points in two different summands witness nontriviality. -/
instance (h : OrdinalCombinatorics.Diamond) : Nontrivial (Space h) := by
  let P := family h
  obtain ⟨x⟩ := (inferInstance : Nonempty (P.X 0))
  obtain ⟨y⟩ := (inferInstance : Nonempty (P.X 1))
  exact ⟨⟨⟨0, x⟩, ⟨1, y⟩, fun he ↦ (zero_ne_one (α := Fin 3)) (congrArg Sigma.fst he)⟩⟩

/-- Every subspace has Lindelöf square, but the whole cube is not
Lindelöf. All crowded subspaces of the example are rigid. -/
theorem example_properties (h : OrdinalCombinatorics.Diamond) :
    FunctionallyCountable (Space h) ∧ CountableSetsClosed (Space h) ∧
    HereditarilyLindelofSpace (Space h) ∧ RigidSpace (Space h) ∧
    (∀ S : Set (Space h), (∀ x : S, ¬ IsOpen {x}) → RigidSpace S) ∧
    (∀ S : Set (Space h), IsLindelof (S ×ˢ S)) ∧
    ¬ LindelofSpace (Fin 3 → Space h) :=
  ⟨(family h).functionally_countable,(family h).countable_closed,(family h).hereditarily_lindelof,
    (family h).rigid,(family h).rigid_subspace,(family h).subspace,(family h).not_lindelof_cube⟩

end TopologyByExample.ProjectiveParity
