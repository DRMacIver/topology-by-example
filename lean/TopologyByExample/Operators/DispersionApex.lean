/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Operators.DispersionGlue
import Mathlib.Topology.Separation.Connected

/-!
# The apex of a space with a dispersion point

Deleting finitely many points away from the apex preserves preconnectedness.
In a nontrivial preconnected T₁ space the remainder is infinite, so every finite
dispersion set must contain the apex. This also detects its image under embeddings.

In a compact Hausdorff continuum a nonempty totally disconnected open set contains
a compact open neighbourhood, which is clopen in the continuum. This rules out
nondegenerate subcontinua in a Hausdorff space with a finite dispersion set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.DispersionCycle

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem totallyDisconnected_preimage {A : Set Y} {f : X → Y}
    (hf : IsEmbedding f) (ht : IsTotallyDisconnected A) : IsTotallyDisconnected (f ⁻¹' A) :=
  hf.isTotallyDisconnected fun t h ↦ ht t (h.trans (image_preimage_subset _ _))

/-- Every Hausdorff space with a finite dispersion set is punctiform. -/
public theorem punctiform_of_finite [T2Space Y] {D : Set Y} (hD : D.Finite)
    (ht : IsTotallyDisconnected Dᶜ) : PunctiformSpace Y := by
  refine ⟨fun K hk hc ↦ ?_⟩
  by_cases h : K ⊆ D
  · exact hc.isDiscrete_iff_subsingleton.mp (hD.subset h).isDiscrete
  obtain ⟨x, hx, hxd⟩ := not_subset.mp h
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : PreconnectedSpace K := isPreconnected_iff_preconnectedSpace.mp hc
  let A := (Subtype.val : K → Y) ⁻¹' Dᶜ
  have ho : IsOpen A := hD.isClosed.isOpen_compl.preimage continuous_subtypeVal
  have : LocallyCompactSpace A := ho.locallyCompactSpace
  have : TotallyDisconnectedSpace A := totallyDisconnectedSpace_subtype_iff.mpr
    (totallyDisconnected_preimage IsEmbedding.subtypeVal ht)
  let z : A := ⟨⟨x, hx⟩, hxd⟩
  obtain ⟨L, hl, hz, -⟩ := exists_compact_subset isOpen_univ (mem_univ z)
  obtain ⟨B, hb, hzb, hbl⟩ := exists_isClopen_mem_of_isOpen isOpen_interior hz
  have hbc := hl.of_isClosed_subset hb.isClosed (hbl.trans interior_subset)
  have hi : IsClopen ((Subtype.val : A → K) '' B) :=
    ⟨(hbc.image continuous_subtypeVal).isClosed, ho.isOpenMap_subtypeVal B hb.isOpen⟩
  have he := hi.eq_univ ⟨z.val, mem_image_of_mem _ hzb⟩
  refine ht K (fun y hy ↦ ?_) hc
  exact Subtype.coe_image_subset A B (he.symm.subset (mem_univ (⟨y, hy⟩ : K)))

variable [PreconnectedSpace X] {p : X}

/-- Removing finitely many points other than the apex preserves preconnectedness. -/
public theorem preconnected_compl_of_finite (hp : IsTotallyDisconnected ({p}ᶜ : Set X))
    {F : Set X} (hF : F.Finite) (h : p ∉ F) : IsPreconnected Fᶜ := by
  revert h
  refine Set.Finite.induction_on F hF ?_ ?_
  · simp only [compl_empty]
    exact fun _ ↦ isPreconnected_univ
  intro a s ha _ ih h
  have hs : p ∉ s := fun hps ↦ h (Or.inr hps)
  have : PreconnectedSpace (sᶜ : Set X) := isPreconnected_iff_preconnectedSpace.mp (ih hs)
  let q : (sᶜ : Set X) := ⟨p, hs⟩
  let b : (sᶜ : Set X) := ⟨a, ha⟩
  have hq : IsTotallyDisconnected ({q}ᶜ : Set (sᶜ : Set X)) := by
    apply IsEmbedding.subtypeVal.isTotallyDisconnected
    have hsub : Subtype.val '' ({q}ᶜ : Set (sᶜ : Set X)) ⊆ ({p}ᶜ : Set X) := by
      rintro _ ⟨y, hy, rfl⟩ he
      exact hy (Subtype.ext he)
    exact fun t ht ↦ hp t (ht.trans hsub)
  have hb : b ≠ q := fun he ↦ h (Or.inl (congrArg Subtype.val he.symm))
  have hi : Subtype.val '' ({b}ᶜ : Set (sᶜ : Set X)) = (insert a s)ᶜ := by
    rw [compl_eq_univ_sdiff {b}, image_sdiff Subtype.val_injective, image_univ,
      Subtype.range_val, image_singleton]
    ext y
    simp [b, and_comm]
  rw [← hi]
  exact (WedgeAt.preconnected_compl_of_ne_dispersion hq hb).image _
    continuous_subtypeVal.continuousOn

variable [T1Space X] [Nontrivial X]

/-- Every finite dispersion set contains the apex. -/
public theorem apex_mem_finite_dispersion (hp : IsTotallyDisconnected ({p}ᶜ : Set X))
    {F : Set X} (hF : F.Finite) (ht : IsTotallyDisconnected Fᶜ) : p ∈ F := by
  have : Infinite X := PreconnectedSpace.infinite
  by_contra h
  exact hF.infinite_compl (ht _ Subset.rfl (preconnected_compl_of_finite hp hF h)).finite

/-- An embedding sends the apex into every finite dispersion set of the target. -/
public theorem embedding_apex_mem (hp : IsTotallyDisconnected ({p}ᶜ : Set X))
    {f : X → Y} (hf : IsEmbedding f) {D : Set Y} (hD : D.Finite)
    (ht : IsTotallyDisconnected Dᶜ) : f p ∈ D :=
  apex_mem_finite_dispersion hp (hD.preimage hf.injective.injOn)
    (totallyDisconnected_preimage hf ht)

/-- Two distinct points away from the apex can be chosen on opposite sides of
an open separation of its complement. -/
public theorem exists_open_sides (hp : IsTotallyDisconnected ({p}ᶜ : Set X)) :
    ∃ (a b : X) (U V : Set X), a ≠ p ∧ b ≠ p ∧ a ≠ b ∧ IsOpen U ∧ IsOpen V ∧
      Disjoint U V ∧ U ∪ V = {p}ᶜ ∧ a ∈ U ∧ b ∈ V := by
  have : Infinite X := PreconnectedSpace.infinite
  have hn : ¬IsPreconnected ({p}ᶜ : Set X) :=
    fun h ↦ (finite_singleton p).infinite_compl (hp _ Subset.rfl h).finite
  simp only [IsPreconnected, not_forall] at hn
  obtain ⟨U, V, hu, hv, hcov, ⟨a, ha, hau⟩, ⟨b, hb, hbv⟩, hd⟩ := hn
  have ho : IsOpen ({p}ᶜ : Set X) := isClosed_singleton.isOpen_compl
  refine ⟨a, b, {p}ᶜ ∩ U, {p}ᶜ ∩ V, ha, hb, ?_, ho.inter hu, ho.inter hv, ?_, ?_,
    ⟨ha, hau⟩, ⟨hb, hbv⟩⟩
  · rintro rfl
    exact hd ⟨a, ha, hau, hbv⟩
  · exact disjoint_left.mpr fun y hy hy' ↦ hd ⟨y, hy.1, hy.2, hy'.2⟩
  · rw [← inter_union_distrib_left, inter_eq_self_of_subset_left hcov]

end TopologyByExample.DispersionCycle
