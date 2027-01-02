/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Logic.OrdinalRecursion

/-!
# The cumulative hierarchy in a membership model

The stage at i is the union of the power sets of the stages at all j ∈ i.
An internal graph on i presents these earlier stages. The recursion uses
functional Replacement and works independently of Foundation.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}} {i j f x X Y : M.Domain}

/-- The next stage given a graph of all previous stages. -/
def HierarchyStep (M : MembershipModel.{u}) (i f X : M.Domain) : Prop :=
  ∀ x, x ∈ X ↔ ∃ j ∈ i, ∃ Y, M.Edge f j Y ∧ x ⊆ Y

derive_membership HierarchyStep

/-- Extensionality determines the stage from the earlier graph. -/
theorem HierarchyStep.unique [M.Has .extensionality] (h : M.HierarchyStep i f X)
    (k : M.HierarchyStep i f Y) : X = Y :=
  ext fun x => (h x).trans (k x).symm

/-- All candidates for membership are subsets of the union of the codomain. -/
theorem HierarchyStep.exists [M.Has .extensionality] [M.Has .pairing] [M.Has .union]
    [M.Has .powerset] [M.Has .separation]
    {B : M.Domain} (hf : M.Maps i B f) : ∃ X, M.HierarchyStep i f X := by
  refine ⟨M.cut (M.power (M.sUnion B)) (fun x => ∃ j ∈ i, ∃ Y, M.Edge f j Y ∧ x ⊆ Y),
    fun x => mem_cut.trans ⟨And.right, fun h => ⟨mem_power.mpr ?_, h⟩⟩⟩
  obtain ⟨j, _, Y, e, sub⟩ := h
  exact fun y hy => mem_sUnion.mpr ⟨Y, hf.target e, sub _ hy⟩

/-- X is the stage of the cumulative hierarchy at ordinal i. -/
def Stage (M : MembershipModel.{u}) (i X : M.Domain) : Prop :=
  M.Ordinal i ∧ ∃ f, ((∃ B, M.Maps i B f) ∧ ∀ j ∈ i, ∀ Y, M.Edge f j Y →
    ∃ g, M.Restriction f j g ∧ M.HierarchyStep j g Y) ∧ M.HierarchyStep i f X

derive_membership Stage

variable (M) in
/-- Stages can be used in the formulas of Separation and Replacement. -/
theorem relDef_stage : M.RelDef M.Stage := by set_definable

/-- Only ordinals index the hierarchy. -/
theorem Stage.ordinal (h : M.Stage i X) : M.Ordinal i := h.1

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .separation]

/-- The first-order formula for a stage agrees with its description by recursion. -/
theorem stage_iff : M.Stage i X ↔
    M.Ordinal i ∧ ∃ f, M.Recurses i M.HierarchyStep f ∧ M.HierarchyStep i f X := by
  simp only [Stage, Recurses, restrictTo.graph_iff, exists_eq_left]

/-- Functional Replacement supplies the graph of all earlier stages. -/
theorem Ordinal.stage [M.Has .union] [M.Has .powerset] [M.Has .replacement]
    (hi : M.Ordinal i) : ∃ X, M.Stage i X := by
  have total (j f) (hf : M.Recurses j M.HierarchyStep f) : ∃ X, M.HierarchyStep j f X := by
    obtain ⟨_, hm⟩ := hf.1
    exact HierarchyStep.exists hm
  obtain ⟨f, hf, _⟩ := hi.recursion M.HierarchyStep (fun j _ => total j)
    (fun _ _ _ _ _ _ h k => h.unique k)
  obtain ⟨X, hX⟩ := total i f hf
  exact ⟨X, stage_iff.mpr ⟨hi, f, hf, hX⟩⟩

open RecursionRun in
/-- Two graphs on the same ordinal agree at every earlier index. -/
theorem Stage.unique (h : M.Stage i X) (k : M.Stage i Y) : X = Y := by
  obtain ⟨hi, f, hf, hX⟩ := stage_iff.mp h
  obtain ⟨_, g, hg, hY⟩ := stage_iff.mp k
  have hd : M.RelDef (pack M.HierarchyStep) := by set_definable
  have hu := Value.unique hi hd fun _ _ _ _ _ _ p q =>
    (pack_iff.mp p).unique (pack_iff.mp q)
  obtain rfl := (recurses_iff.mpr hf).ext (recurses_iff.mpr hg) hi hu
  exact hX.unique hY

/-- Membership can be stated independently of the graph witnessing the recursion. -/
theorem Stage.mem_iff (h : M.Stage i X) :
    x ∈ X ↔ ∃ j ∈ i, ∃ Y, M.Stage j Y ∧ x ⊆ Y := by
  obtain ⟨hi, f, hf, hX⟩ := stage_iff.mp h
  have stage {j Y} (hj : j ∈ i) (e : M.Edge f j Y) : M.Stage j Y :=
    stage_iff.mpr ⟨hi.mem hj, _, recurses_iff.mp
      ((recurses_iff.mpr hf).restrict (hi.mem hj) (hi.1 _ hj)), hf.2 j hj Y e⟩
  rw [hX x]
  constructor
  · rintro ⟨j, hj, Y, e, sub⟩
    exact ⟨j, hj, Y, stage hj e, sub⟩
  rintro ⟨j, hj, Y, hY, sub⟩
  obtain ⟨_, hm⟩ := hf.1
  obtain ⟨Z, _, e⟩ := hm.total hj
  obtain rfl := hY.unique (stage hj e)
  exact ⟨j, hj, _, e, sub⟩

/-- Inclusion of the indices implies inclusion of the corresponding stages. -/
theorem Stage.mono (h : M.Stage i X) (k : M.Stage j Y) (le : i ⊆ j) : X ⊆ Y := by
  intro x hx
  obtain ⟨a, ha, Z, hZ, sub⟩ := h.mem_iff.mp hx
  exact k.mem_iff.mpr ⟨a, le _ ha, Z, hZ, sub⟩

end TopologyByExample.Forcing.MembershipModel
