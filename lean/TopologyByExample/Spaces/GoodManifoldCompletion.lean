/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldLocal
public import TopologyByExample.Theorems.SlitCompletion

/-!
# Transporting an actual slit completion to the fixed stage carrier

At a positive index the completed carrier is exactly the old carrier together
with one new fibre. The literal carrier equivalence transports an actual slit
completion topology onto that stage, preserving every old and new point label.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.GoodManifold

/-- The literal carrier equivalence for one positive attachment. -/
def stageSumEquiv (a : PositiveIndex) : (old a.val ⊕ Fibre) ≃ stage a.val := by
  classical
  have hf : Function.Injective (fibrePoint a) := by
    intro r s h
    exact congrArg Prod.snd (Sum.inr.inj h)
  exact ((Equiv.refl (old a.val)).sumCongr
    ((Equiv.ofInjective (fibrePoint a) hf).trans (Set.equivOfEq (stage_diff_old a).symm))).trans
    (Equiv.Set.sumDiffSubset (old_subset_stage a.val))

/-- The old summand retains its exact carrier point. -/
@[simp] theorem stageSumEquiv_inl (a : PositiveIndex) (p : old a.val) :
    (stageSumEquiv a (Sum.inl p)).val = p.val := rfl

/-- The new summand is exactly the newly inserted fibre. -/
@[simp] theorem stageSumEquiv_inr (a : PositiveIndex) (r : Fibre) :
    stageSumEquiv a (Sum.inr r) = stageFibre a.val a le_rfl r := rfl

variable (a : PositiveIndex) [TopologicalSpace (old a.val)]
  (C : SlitCompletion.Data (old a.val) Fibre)

/-- The literal equivalence, with the source now carrying its actual completion topology. -/
def completionStageEquiv : C.Space ≃ stage a.val := stageSumEquiv a

/-- The actual completion topology transported to the fixed completed-stage carrier. -/
@[instance_reducible] def completedStageTopology : TopologicalSpace (stage a.val) :=
  TopologicalSpace.induced (completionStageEquiv a C).symm inferInstance

/-- The fixed stage carrier equipped with this particular actual completion topology. -/
def CompletedStage (_C : SlitCompletion.Data (old a.val) Fibre) := stage a.val

instance : TopologicalSpace (CompletedStage a C) := completedStageTopology a C

/-- The transported stage and the actual completion are homeomorphic by their literal labels. -/
def completedStageHomeomorph : CompletedStage a C ≃ₜ C.Space := by
  let e : CompletedStage a C ≃ C.Space := (completionStageEquiv a C).symm
  exact e.toHomeomorphOfIsInducing ⟨rfl⟩

/-- The coordinate transport sends each old point to its unchanged stage label. -/
@[simp] theorem completedStageHomeomorph_symm_old (p : old a.val) :
    ((completedStageHomeomorph a C).symm (C.old p)).val = p.val := rfl

/-- The coordinate transport sends each new point to its literal new-fibre label. -/
@[simp] theorem completedStageHomeomorph_symm_fibre (r : Fibre) :
    (completedStageHomeomorph a C).symm (C.fibre r) = stageFibre a.val a le_rfl r := rfl

/-- The completed-stage coordinate sends an old literal point back to the old summand. -/
@[simp] theorem completedStageHomeomorph_old (p : old a.val) :
    completedStageHomeomorph a C ⟨p.val, old_subset_stage a.val p.property⟩ = C.old p := by
  apply (completedStageHomeomorph a C).symm.injective
  simp only [Homeomorph.symm_apply_apply]
  rfl

/-- The completed-stage coordinate sends the new literal fibre to the new summand. -/
@[simp] theorem completedStageHomeomorph_fibre (r : Fibre) :
    completedStageHomeomorph a C (stageFibre a.val a le_rfl r) = C.fibre r := by
  apply (completedStageHomeomorph a C).symm.injective
  exact (completedStageHomeomorph a C).symm_apply_apply (stageFibre a.val a le_rfl r)

/-- The unchanged old-stage inclusion is an open embedding after completion. -/
theorem isOpenEmbedding_completed_old :
    @IsOpenEmbedding (old a.val) (stage a.val) inferInstance (completedStageTopology a C)
      (fun p ↦ ⟨p.val, old_subset_stage a.val p.property⟩) := by
  let := completedStageTopology a C
  exact (completedStageHomeomorph a C).symm.isOpenEmbedding.comp C.isOpenEmbedding_old

/-- Any actual old-stage plane chart gives the completed-stage plane chart. -/
def completedStageChart (e : old a.val ≃ₜ (ℝ × ℝ)) :
    @Homeomorph (stage a.val) (ℝ × ℝ) (completedStageTopology a C) inferInstance :=
  (completedStageHomeomorph a C).trans (C.chart e)

end TopologyByExample.GoodManifold
