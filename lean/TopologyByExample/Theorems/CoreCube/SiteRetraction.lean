/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.SiteExtension
public import TopologyByExample.Theorems.CoreCube.Retraction
public import TopologyByExample.Theorems.CoreCube.RowCategory
public import TopologyByExample.Theorems.CoreCube.RealTests
import Mathlib.Topology.Baire.BaireMeasurable

/-!
# Category, cozero complements and cuts under attachment

The projection onto the bare row space is open. Both directions of the
retraction preserve meagreness under preimages, and a real-valued function
cannot distinguish any point from its site. For cuts we use the projection
to the original base, whose fibres are singletons off the marks and attachment sites.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace ContinuousMap

namespace TopologyByExample.CoreCube.SiteExtension

open Space

variable {A : Design} {Y : Type} [TopologicalSpace Y] (L : SiteExtension A Y)

/-- Attaching the new points preserves the homotopy type of the base. -/
def equivalence : Y ≃ₕ A.B where
  toFun := ⟨L.proj, L.continuous_proj⟩
  invFun := ⟨L.sectionMap, L.continuous_sectionMap⟩
  left_inv := SpecializationContractions.homotopic_of_specializes L.specializes_proj
  right_inv := by
    apply SpecializationContractions.homotopic_of_specializes
    intro b
    change L.proj (L.sectionMap b) ⤳ b
    rw [L.left_proj]

theorem openQuotient : IsOpenQuotientMap L.r := by
  refine ⟨L.left.surjective, L.cont, fun U hu ↦ ?_⟩
  have he : L.r '' U = L.i ⁻¹' U := by
    ext b
    exact ⟨by rintro ⟨x, hx, rfl⟩; exact (L.gen x).mem_open hu hx,
      fun h ↦ ⟨L.i b, h, L.left b⟩⟩
  rw [he]
  exact hu.preimage L.emb.continuous

include L

theorem meagre_iff : IsMeagre (univ : Set Y) ↔ IsMeagre (univ : Set A.B) := by
  refine Iff.trans ?_ (Space.meagre_iff (A := A) (S := Empty) (T := Empty))
  exact ⟨fun h ↦ h.preimage_of_isOpenMap L.emb.continuous L.emb.isOpenMap,
    fun h ↦ h.preimage_of_isOpenMap L.cont L.openQuotient.isOpenMap⟩

theorem baire_iff : BaireSpace Y ↔ BaireSpace A.B :=
  Iff.trans ⟨fun _ ↦ L.openQuotient.baireSpace,
    fun _ ↦ baireSpace_of_isInducing_of_denseRange L.emb.isInducing L.dense⟩
    (Space.baire_iff (A := A) (S := Empty) (T := Empty))

/-- Cozero sets pull back from the base. -/
theorem cozero_iff : CozeroComplementedSpace Y ↔ CozeroComplementedSpace A.B := by
  refine Iff.trans ?_ (Space.cozero_iff (A := A) (S := Empty) (T := Empty))
  constructor
  · intro _
    refine ⟨fun U hu ↦ ?_⟩
    obtain ⟨V, hv, hd, h⟩ := CozeroComplementedSpace.out _ (hu.preimage L.cont)
    have he : L.i ⁻¹' (L.r ⁻¹' U) = U := by
      ext b
      simp only [mem_preimage, L.left b]
    refine ⟨L.i ⁻¹' V, hv.preimage L.emb.continuous, ?_, ?_⟩
    · rw [← he]
      exact hd.preimage L.i
    · rw [← he, ← preimage_union]
      exact h.preimage L.emb.isOpenMap
  · intro _
    refine ⟨fun U hu ↦ ?_⟩
    obtain ⟨V, hv, hd, h⟩ := CozeroComplementedSpace.out _ (hu.preimage L.emb.continuous)
    have he : L.r ⁻¹' (L.i ⁻¹' U) = U := by
      obtain ⟨f, hf, he⟩ := hu
      ext y
      apply not_iff_not.mp
      change L.i (L.r y) ∈ Uᶜ ↔ y ∈ Uᶜ
      rw [← he, mem_preimage, mem_preimage, ((L.gen y).map hf).eq]
    refine ⟨L.r ⁻¹' V, hv.preimage L.cont, ?_, ?_⟩
    · rw [← he]
      exact hd.preimage L.r
    · rw [← he, ← preimage_union]
      exact h.preimage L.openQuotient.isOpenMap

theorem unique_off_sites {K : Set Y} {b : A.B} (hb : b ∉ L.sites K)
    {y : Y} (hy : y ∈ K) (h : L.proj y = b) :
    y = L.sectionMap b := by
  have hi : y ∈ range L.i := by
    by_contra hn
    exact hb (.inr ⟨y, ⟨hy, hn⟩, h⟩)
  obtain ⟨x, rfl⟩ := hi
  exact (congrArg L.i (L.left x).symm).trans
    (congrArg L.i (foot_unique (fun hd ↦ hb (.inl hd)) h))

/-- It suffices to exhibit a cut point away from the sites. -/
theorem has_cut [PreconnectedSpace Y]
    (h : ∃ b ∉ L.sites univ, ¬IsPreconnected ({b}ᶜ : Set A.B)) : HasCutPoint Y := by
  obtain ⟨b, hb, hc⟩ := h
  refine ⟨L.sectionMap b, fun g ↦ hc ?_⟩
  have he : L.proj '' ({L.sectionMap b}ᶜ : Set Y) = {b}ᶜ := by
    ext x
    exact ⟨by rintro ⟨y, hy, rfl⟩ h'; exact hy (L.unique_off_sites hb (mem_univ _) h'),
      fun hx ↦ ⟨L.sectionMap x, fun h' ↦ hx (L.left_proj.injective h'), L.left_proj _⟩⟩
  rw [← he]
  exact g.image _ L.continuous_proj.continuousOn

/-- Dense connected punctures of the base exclude every possible cut. -/
theorem no_cut (h : ∀ b : A.B, IsPreconnected ({b}ᶜ : Set A.B) ∧ Dense ({b}ᶜ : Set A.B)) :
    ¬HasCutPoint Y := by
  intro hc
  obtain ⟨y, hy⟩ := hc.exists_point
  obtain ⟨hp, hd⟩ := h (L.proj y)
  apply hy
  have hr : DenseRange L.sectionMap := fun z ↦
    (L.specializes_proj z).mem_closed isClosed_closure (subset_closure (mem_range_self _))
  refine (hp.image L.sectionMap L.continuous_sectionMap.continuousOn).subset_closure ?_
    (fun z _ ↦ hr.dense_image L.continuous_sectionMap hd z)
  rintro _ ⟨b, hb, rfl⟩ he
  exact hb ((L.left_proj b).symm.trans (congrArg L.proj (show L.sectionMap b = y from he)))

end TopologyByExample.CoreCube.SiteExtension
