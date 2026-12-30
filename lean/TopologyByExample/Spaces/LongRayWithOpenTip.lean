/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroMore
import all TopologyByExample.Theorems.CozeroMore

/-!
# The closed long ray with an extra open point

Attach an isolated point specializing to the endpoint. Every real-valued
continuous function factors through the original ray. Every dense cozero
set on the ray contains the endpoint, so a cozero pair with dense union
still has dense union after pullback.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology OnePoint

namespace TopologyByExample.LongRayWithOpenTip

/-- The closed long ray. -/
abbrev Ray := OnePoint LongRay

/-- A copy of the closed long ray plus a single extra point. -/
inductive Space
  | base (x : Ray)
  | tip

open Space

/-- Every neighbourhood of the right endpoint includes the extra point. -/
instance : TopologicalSpace Space where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ (base ∞ ∈ U → tip ∈ U)
  isOpen_univ := ⟨by simp, fun _ ↦ trivial⟩
  isOpen_inter _ _ h k := ⟨h.1.inter k.1, fun hx ↦ ⟨h.2 hx.1, k.2 hx.2⟩⟩
  isOpen_sUnion S h := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (h _ hU).1
    intro hx
    obtain ⟨U, hU, hu⟩ := mem_sUnion.mp hx
    exact mem_sUnion.mpr ⟨U, hU, (h _ hU).2 hu⟩

/-- The endpoint and the extra point are distinct. -/
theorem nontrivial : Nontrivial Space :=
  ⟨base ∞, tip, by simp⟩

private theorem open_tip : IsOpen ({tip} : Set Space) := by
  have he : base ⁻¹' {tip} = (∅ : Set Ray) := by ext x; simp
  exact ⟨he.symm ▸ isOpen_empty, fun _ ↦ rfl⟩

/-- The added point is isolated. -/
theorem hasIsolatedPoint : HasIsolatedPoint Space :=
  ⟨tip, open_tip⟩

private theorem continuous_base : Continuous base := continuous_def.mpr fun _ hu ↦ hu.1

private theorem tip_specializes : tip ⤳ base ∞ :=
  specializes_iff_forall_open.mpr fun _ hu ↦ hu.2

/-- The closure of the added point meets the connected original ray. -/
theorem connected : PreconnectedSpace Space := by
  have he : range base ∪ closure ({tip} : Set Space) = univ := by
    apply eq_univ_of_forall
    rintro (x | _)
    · exact Or.inl (mem_range_self _)
    · exact Or.inr (subset_closure rfl)
  rw [preconnectedSpace_iff_univ, ← he]
  exact (isPreconnected_range continuous_base).union (base ∞) (mem_range_self _)
    (specializes_iff_mem_closure.mp tip_specializes) isPreconnected_singleton.closure

/-- Collapse the new point to the right endpoint. -/
def project : Space → Ray
  | base x => x
  | tip => ∞

private theorem continuous_project : Continuous project :=
  continuous_def.mpr fun _ hu ↦ ⟨hu, fun h ↦ h⟩

private theorem saturated {U : Set Space} (hu : IsCozero U) :
    project ⁻¹' (base ⁻¹' U) = U := by
  obtain ⟨f, hf, he⟩ := hu
  have ht : f tip = f (base ∞) := (tip_specializes.map hf).eq
  ext x
  cases x with
  | base x => exact Iff.rfl
  | tip =>
    change base ∞ ∈ U ↔ tip ∈ U
    apply not_iff_not.mp
    change base ∞ ∈ Uᶜ ↔ tip ∈ Uᶜ
    rw [← he, mem_preimage, mem_preimage, ht]

/-- Dense cozero sets on the closed long ray cannot omit the endpoint. -/
private theorem endpoint_mem {U : Set Ray} (hu : IsCozero U) (hd : Dense U) : ∞ ∈ U := by
  by_contra hm
  obtain ⟨b, hb⟩ := CozeroMore.bounded
    (fun _ ↦ LongRay.bddAbove_of_countable) hu (OnePoint.some : LongRay → Ray)
    fun _ hc hs ↦ CozeroMore.bounded_infty hc (fun hx ↦ hm (hs hx))
  obtain ⟨a, ha⟩ := exists_gt b
  obtain ⟨_, ⟨x, hx, rfl⟩, h⟩ := dense_iff_inter_open.mp hd _
    (OnePoint.isOpen_image_coe.mpr (isOpen_Ioi (a := b))) ⟨_, a, ha, rfl⟩
  exact (mem_Ioi.mp hx).not_ge (hb h)

/-- Pull back a cozero pair. Its dense union contains the added isolated point. -/
theorem cozeroComplemented : CozeroComplementedSpace Space := by
  constructor
  intro U hu
  let W := base ⁻¹' U
  have hw : IsCozero W := hu.preimage continuous_base
  obtain ⟨V, hv, hd, he⟩ := CozeroMore.closedRay.out _ hw
  refine ⟨_, hv.preimage continuous_project, ?_, ?_⟩
  · rw [← saturated hu]
    exact hd.preimage project
  rw [← saturated hu, ← preimage_union]
  rintro (x | _)
  · have hs : base '' (W ∪ V) ⊆ project ⁻¹' (W ∪ V) := by
      rintro _ ⟨y, hy, rfl⟩
      exact hy
    exact closure_mono hs
      (image_closure_subset_closure_image continuous_base ⟨x, he x, rfl⟩)
  · exact subset_closure (show tip ∈ project ⁻¹' (W ∪ V) from
      endpoint_mem (CozeroMore.union hw hv) he)

/-- A cozero set separating the ends of the ray pulls back to a nonempty
cozero set whose closure misses the isolated point. -/
theorem not_basicallyDisconnected : ¬BasicallyDisconnectedSpace Space := by
  intro h
  let := connected
  let p : Ray := OnePoint.some (⊥ : LongRay)
  obtain ⟨U, hu, hd, hp⟩ := CozeroMore.separate
    (isClosed_singleton (x := (∞ : Ray))) (isClosed_singleton (x := p))
    (by simp [p])
  have hx : base p ∈ project ⁻¹' U := hp rfl
  have he := (hu.preimage continuous_project).isClopen_closure.eq_univ
    ⟨_, subset_closure hx⟩
  have ht : tip ∈ closure (project ⁻¹' U) := he.symm ▸ mem_univ _
  obtain ⟨_, rfl, hm⟩ := mem_closure_iff.mp ht _ open_tip rfl
  exact disjoint_left.mp hd rfl hm

end TopologyByExample.LongRayWithOpenTip
