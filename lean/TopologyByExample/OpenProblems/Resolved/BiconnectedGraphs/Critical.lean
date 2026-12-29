/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
import TopologyByExample.Theorems.SparseTwin010
import TopologyByExample.Theorems.CpExtraDensity
import TopologyByExample.Theorems.CompactHausdorffBatch11LocallyCompactParacompact

/-!
# Countable coordinate tests for separations

If an open pair is disjoint, only finitely many single-coordinate
changes at a given point of one side can reach the other. Over each
member of a countable dense subset of the base this gives a point-finite
open family in a product of real lines. That product is a Baire space
with the countable chain condition, so each such family is countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs

open TopologicalSpace

variable {I X : Type} [TopologicalSpace X] [DecidableEq I]
  {U V : Set (X × (I → ℝ))}

/-- Replace the value of one real coordinate. -/
def alter (i : I) (r : ℝ) (p : X × (I → ℝ)) := (p.1,update p.2 i r)

theorem alter_cont (i : I) (r : ℝ) :
    Continuous (alter i r : X × (I → ℝ) → _) :=
  continuous_fst.prodMk (continuous_snd.update i continuous_const)

/-- At a critical coordinate a change of one value takes a point
from the first open set to the second. -/
def critical (U V : Set (X × (I → ℝ))) : Set I :=
  {i | ∃ p ∈ U, ∃ r, alter i r p ∈ V}

private theorem finite_hits (hu : IsOpen U) (hd : Disjoint U V)
    (p : X × (I → ℝ)) : {i | p ∈ U ∧ ∃ r, alter i r p ∈ V}.Finite := by
  by_cases hp : p ∈ U
  · have ho : IsOpen ((fun y ↦ (p.1,y)) ⁻¹' U) :=
      hu.preimage (continuous_const.prodMk continuous_id)
    obtain ⟨F,W,hw,hs⟩ := isOpen_pi_iff.mp ho p.2 hp
    refine F.finite_toSet.subset ?_
    rintro i ⟨_,r,hr⟩
    by_contra hn
    refine disjoint_left.mp hd (hs ?_) hr
    intro j hj
    rw [update_of_ne (show j ≠ i by rintro rfl; contradiction)]
    exact (hw j hj).2
  exact finite_empty.subset fun _ hi ↦ (hp hi.1).elim

theorem countable_critical [SeparableSpace X] (hu : IsOpen U) (hv : IsOpen V)
    (hd : Disjoint U V) : (critical U V).Countable := by
  let F (i : I) := U ∩ ⋃ r, alter i r ⁻¹' V
  have ho (i) : IsOpen (F i) :=
    hu.inter (isOpen_iUnion fun r ↦ hv.preimage (alter_cont i r))
  let J (x : X) := {i | ∃ y, (x,y) ∈ F i}
  have hj (x : X) : (J x).Countable := by
    have : BaireSpace (I → ℝ) := ProductRealBaire.baireSpace
    let W (i : J x) := (fun y ↦ (x,y)) ⁻¹' F i.val
    rw [← countable_coe_iff]
    refine CompactHausdorff.countable_of_pointFinite_open_ccc_baire
      (ccc_pi_of_separable (Y := fun _ : I ↦ ℝ)) (U := W)
      (fun i ↦ ⟨(ho _).preimage (continuous_const.prodMk continuous_id),i.property⟩) ?_
    intro y
    refine ((finite_hits hu hd (x,y)).preimage
      ((Subtype.val_injective : Injective (Subtype.val : J x → I)).injOn)).subset ?_
    intro i hi
    obtain ⟨hh,hh'⟩ := hi
    obtain ⟨r,hr⟩ := mem_iUnion.mp hh'
    exact ⟨hh,r,hr⟩
  obtain ⟨D,hD,hd⟩ := exists_countable_dense X
  refine (hD.biUnion fun x _ ↦ hj x).mono ?_
  rintro i ⟨p,hp,r,hr⟩
  have he : p ∈ F i := ⟨hp,mem_iUnion.mpr ⟨r,hr⟩⟩
  obtain ⟨_,hx,q,hq,rfl⟩ := hd.exists_mem_open (isOpenMap_fst _ (ho i))
    ⟨p.1,mem_image_of_mem _ he⟩
  exact mem_biUnion hx ⟨q.2,hq⟩

end TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs
