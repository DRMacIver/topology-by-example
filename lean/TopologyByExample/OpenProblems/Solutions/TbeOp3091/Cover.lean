/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.OpenProblems.RecentProgress2

/-!
# Locally finite covers with discrete layers and private centers

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3091

open Set Filter Topology TopologicalSpace Function

noncomputable section

variable {X : Type} [MetricSpace X]

private theorem private_subcover {I : Type} (V : I → Set X) (hv : ∀ x, ∃ i, x ∈ V i)
    (hl : LocallyFinite V) : ∃ J : Set I, (∀ x, ∃ i ∈ J, x ∈ V i) ∧
      ∀ i ∈ J, ∃ x ∈ V i, ∀ j ∈ J, x ∈ V j → j = i := by
  classical
  let S := {J : Set I | ∀ x, ∃ i ∈ J, x ∈ V i}
  have chainCover : ∀ c ⊆ S, IsChain (· ⊆ ·) c → c.Nonempty →
      ∃ lb ∈ S, ∀ s ∈ c, lb ⊆ s := by
    intro c hc chain hne
    refine ⟨⋂₀ c, ?_, fun _ h ↦ sInter_subset_of_mem h⟩
    intro x
    let T := {i | x ∈ V i}
    have hT : T.Finite := hl.point_finite x
    let f (A : Set I) := A ∩ T
    have hf : (f '' c).Finite := hT.powerset.subset (by
      rintro _ ⟨A, -, rfl⟩
      exact inter_subset_right)
    obtain ⟨K, hK⟩ := hf.exists_minimal (hne.image f)
    obtain ⟨A, hA, rfl⟩ := hK.prop
    obtain ⟨i, hi, hx⟩ := hc hA x
    refine ⟨i, mem_sInter.mpr fun D hD ↦ ?_, hx⟩
    rcases chain.total hA hD with h | h
    · exact h hi
    · exact (hK.le_of_le (mem_image_of_mem f hD) (inter_subset_inter_left _ h) ⟨hi, hx⟩).1
  obtain ⟨J, -, hJ⟩ := zorn_superset_nonempty S chainCover
    univ (fun x ↦ (hv x).imp fun i hi ↦ ⟨trivial, hi⟩)
  · refine ⟨J, hJ.prop, fun i hi ↦ ?_⟩
    by_contra! h
    have cov : J \ {i} ∈ S := by
      intro x
      obtain ⟨j, hj, hx⟩ := hJ.prop x
      by_cases he : j = i
      · subst j
        obtain ⟨k, hk, hxk, hki⟩ := h x hx
        exact ⟨k, ⟨hk, hki⟩, hxk⟩
      · exact ⟨j, ⟨hj, he⟩, hx⟩
    exact (hJ.le_of_le cov sdiff_subset hi).2 rfl

/-- A locally finite open cover divided into discrete layers, with a private point per member. -/
structure ColoredCover (X : Type) [MetricSpace X] where
  /-- Index set for the open sets. -/
  I : Type
  /-- Members of the cover. -/
  U : I → Set X
  /-- An open neighborhood from the cover around each point. -/
  covers : ∀ x, ∃ i, x ∈ U i
  /-- All members are open. -/
  opened : ∀ i, IsOpen (U i)
  /-- The entire family is locally finite. -/
  finiteNear : LocallyFinite U
  /-- Discrete layer of a member. -/
  color : I → ℕ
  /-- A neighborhood can intersect at most one member of a given layer. -/
  discrete : ∀ n x, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ ∀ i j,
    color i = n → color j = n → (W ∩ U i).Nonempty → (W ∩ U j).Nonempty → i = j
  /-- Chosen center of each member. -/
  center : I → X
  /-- Each center belongs to its member. -/
  center_mem : ∀ i, center i ∈ U i
  /-- It belongs to no other member. -/
  sole : ∀ i j, center i ∈ U j → j = i

/-- Neighborhoods satisfying a hereditary smallness condition have a colored cover refinement. -/
theorem colored_cover_exists (small : Set X → Prop)
    (down : ∀ {A B : Set X}, A ⊆ B → small B → small A)
    (localSmall : ∀ x : X, ∃ W ∈ 𝓝 x, small W) :
    ∃ C : ColoredCover X, ∀ i, small (C.U i) := by
  classical
  let : SigmaDiscreteBase X := sigmaDiscreteBase_of_metrizableSpace
  obtain ⟨B, base, disc⟩ := SigmaDiscreteBase.exists_basis (X := X)
  let I := {U : Set X // (U ∈ ⋃ n, B n) ∧ small U}
  have co (x : X) : ∃ i : I, x ∈ i.val := by
    obtain ⟨W, hw, hs⟩ := localSmall x
    obtain ⟨U, hu, hx, hsub⟩ := base.mem_nhds_iff.mp hw
    exact ⟨⟨U, hu, down hsub hs⟩, hx⟩
  obtain ⟨V, vo, vc, vl, vs⟩ := precise_refinement (fun i : I ↦ i.val)
    (fun i ↦ base.isOpen i.property.1) (iUnion_eq_univ_iff.mpr co)
  obtain ⟨J, hJ, priv⟩ := private_subcover V (iUnion_eq_univ_iff.mp vc) vl
  choose ctr hctr hsole using fun i : ↥J ↦ priv i.val i.property
  choose col hcol using fun i : I ↦ mem_iUnion.mp i.property.1
  refine ⟨⟨↥J, fun i ↦ V i.val, ?_, fun i ↦ vo i.val, vl.comp_injective Subtype.val_injective,
    fun i ↦ col i.val, ?_, ctr, hctr, fun i j h ↦ Subtype.ext (hsole i j.val j.property h)⟩,
    fun i ↦ down (vs i.val) i.val.property.2⟩
  · intro x
    obtain ⟨i, hi, hv⟩ := hJ x
    exact ⟨⟨i, hi⟩, hv⟩
  · intro n x
    obtain ⟨W, hw, hx, hdis⟩ := disc n x
    refine ⟨W, hw, hx, fun i j hi hj ⟨a, ha, hai⟩ ⟨b, hb, hbj⟩ ↦ ?_⟩
    let i' : ↥(B n) := ⟨i.val.val, hi ▸ hcol i.val⟩
    let j' : ↥(B n) := ⟨j.val.val, hj ▸ hcol j.val⟩
    have he := hdis i' j' ⟨a, ha, vs i.val hai⟩ ⟨b, hb, vs j.val hbj⟩
    have eqset : i.val.val = j.val.val := congrArg (fun v : ↥(B n) ↦ v.val) he
    exact Subtype.ext (Subtype.ext eqset)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp3091

