/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
public import TopologyByExample.Operators.RigidAttachmentDispersion
public import TopologyByExample.Spaces.RigidSlots
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.SumRigidSeparation

/-!
# A disconnected rigid compactum with countable dispersion

Each subtree is a retract of the locally connected attachment over one point.
Two different subtrees have no homeomorphism between them, so their disjoint sum is rigid.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace
open TopologyByExample.RigidDendriteConstruction TopologyByExample.RigidAttachmentsConstruction

namespace TopologyByExample.OpenProblems.Resolved.RigidDendritePair

private def project (n : ℕ) (z : ℕ → unitInterval) (e : ℕ) : unitInterval :=
  if stemEdge n ∈ ancestors e then z e else 0

private theorem project_eq {n m : ℕ} {z : ℕ → unitInterval} (hz : IsSubtreePoint m z) :
    project n z = if m = n then z else 0 := by
  funext e
  by_cases he : z e = 0
  · split <;> simp [project, he]
  have hp : 0 < (z e : ℝ) := lt_of_le_of_ne (z e).property.1 fun h ↦ he (Subtype.ext h.symm)
  have ha := isSubtreePoint_stemEdge_mem_ancestors hz hp
  by_cases hm : m = n
  · subst m
    simp [project, ha]
  · have hn : stemEdge n ∉ ancestors e := fun h ↦ hm (stemEdge_eq_of_ancestors ha h)
    simp [project, hm, hn]

private theorem subtree_locallyConnected (n : ℕ) : LocallyConnectedSpace (RigidSubtree n) := by
  let d : ℕ → Unit := fun _ ↦ ()
  have : LocallyConnectedSpace (RigidAttachment Unit d) := RigidAttachment.locallyConnectedSpace
  have hmem (x : RigidAttachment Unit d) : IsSubtreePoint n (project n x.val.2) := by
    rcases x.property with hx | ⟨m, _, hm⟩
    · rw [hx, project_eq (isSubtreePoint_zero n), ite_eq_left rfl]
      exact isSubtreePoint_zero n
    rw [project_eq hm]
    split
    · subst m
      exact hm
    · exact isSubtreePoint_zero n
  let r : RigidAttachment Unit d → RigidSubtree n := fun x ↦ ⟨_, hmem x⟩
  have hr : Continuous r := by
    refine Continuous.subtype_mk (continuous_pi fun e ↦ ?_) _
    by_cases h : stemEdge n ∈ ancestors e
    · simp only [project, ite_eq_left h]
      exact (continuous_apply e).comp (continuous_snd.comp continuous_subtypeVal)
    · simp only [project, ite_eq_right h]
      exact continuous_const
  have hi : Function.LeftInverse r (RigidAttachment.fiberIncl (d := d) n) := by
    intro z
    apply Subtype.ext
    change project n z.val = z.val
    rw [project_eq z.property, ite_eq_left rfl]
  exact (IsQuotientMap.of_inverse (RigidAttachment.continuous_fiberIncl n) hr hi).isCoinducing
    |>.locallyConnectedSpace

private theorem subtree_no_isolated (n : ℕ) : ¬ HasIsolatedPoint (RigidSubtree n) := by
  rw [hasIsolatedPoint_iff]
  rintro ⟨x, hx⟩
  exact RigidSubtree.not_isOpen_singleton n x hx

/-- Two non-homeomorphic rigid subtrees give the compactum requested in TBE-OP-11633. -/
public theorem exists_compactum : FrontierMined.PolishObstructionRowMUA11633 := by
  refine ⟨RigidSubtree 0 ⊕ RigidSubtree 1, inferInstance, inferInstance, inferInstance,
    fun _ ↦ not_preconnectedSpace_sum
      (X := RigidSubtree 0) (Y := RigidSubtree 1) inferInstance,
    locallyConnectedSpace_sum_iff.mpr ⟨subtree_locallyConnected 0, subtree_locallyConnected 1⟩,
    PolishSpaces.sum_hasCountableDispersionSet_iff.mpr
      ⟨RigidSubtree.hasCountableDispersionSet 0, RigidSubtree.hasCountableDispersionSet 1⟩,
    inferInstance, fun h ↦ (PolishSpaces.sum_hasIsolatedPoint_iff.mp h).elim
      (subtree_no_isolated 0) (subtree_no_isolated 1), ?_⟩
  have := RigidSubtree.rigidSpace 0
  have := RigidSubtree.rigidSpace 1
  apply HomeoGroups.rigidSpace_sum_of_forall_not_isClopen_left
  intro f hf hc
  have hs : Function.Surjective f := range_eq_univ.mp (hc.eq_univ (range_nonempty f))
  exact Nat.zero_ne_one (RigidSubtree.homeomorph_eq (hf.toHomeomorphOfSurjective hs))

end TopologyByExample.OpenProblems.Resolved.RigidDendritePair
