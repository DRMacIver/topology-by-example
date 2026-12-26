/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.RadialMore
import TopologyByExample.Theorems.ExtensionTransfers
import all TopologyByExample.Theorems.RadialMore

/-!
# Tests on locally closed subspaces

The image together with the exterior of its closure is open. At an image
point this allows us to restrict a weak base or the tail of a transfinite
sequence. Several other properties pass by factoring through the closure.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Filter Topology

namespace TopologyByExample.Subspaces

open RadialMore

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : Y → X}

private theorem into_closure (hf : IsEmbedding f) (hl : IsLocallyClosed (range f)) :
    ∃ g : Y → closure (range f), IsOpenEmbedding g := by
  let g (y : Y) : closure (range f) := ⟨f y, subset_closure (mem_range_self y)⟩
  have hi : IsInducing g := IsInducing.subtypeVal.of_comp_iff.mp hf.isInducing
  refine ⟨g, ⟨⟨hi, fun _ _ h ↦ hf.injective (congrArg Subtype.val h)⟩, ?_⟩⟩
  have eq : range g = Subtype.val ⁻¹' range f := by
    ext x
    exact ⟨fun ⟨y, hy⟩ ↦ ⟨y, congrArg Subtype.val hy⟩, fun ⟨y, hy⟩ ↦ ⟨y, Subtype.ext hy⟩⟩
  rw [eq]
  exact hl.isOpen_preimage_val_closure

/-- Quasi-sobriety restricts through the closure. -/
public theorem quasiSober [QuasiSober X] (hf : IsEmbedding f) (hl : IsLocallyClosed (range f)) :
    QuasiSober Y := by
  obtain ⟨_, hg⟩ := into_closure hf hl
  have := (isClosed_closure (s := range f)).isClosedEmbedding_subtypeVal.quasiSober
  exact hg.quasiSober

/-- Sobriety also retains the uniqueness of generic points. -/
public theorem sober [SoberSpace X] (hf : IsEmbedding f) (hl : IsLocallyClosed (range f)) :
    SoberSpace Y := by
  have := quasiSober hf hl
  have := hf.t0Space
  constructor

/-- A compact-open basis restricts to a locally closed subspace. -/
public theorem compactOpenBasis [PrespectralSpace X] (hf : IsEmbedding f)
    (hl : IsLocallyClosed (range f)) : PrespectralSpace Y := by
  obtain ⟨_, hg⟩ := into_closure hf hl
  have := PrespectralSpace.of_isClosedEmbedding _
    (isClosed_closure (s := range f)).isClosedEmbedding_subtypeVal
  exact hg.prespectralSpace

/-- Sequentiality restricts through the closure. -/
public theorem sequential [SequentialSpace X] (hf : IsEmbedding f)
    (hl : IsLocallyClosed (range f)) :
    SequentialSpace Y := by
  obtain ⟨_, hg⟩ := into_closure hf hl
  have := PointExtension.sequential_closed
    (isClosed_closure (s := range f)).isClosedEmbedding_subtypeVal
  exact PointExtension.sequential_open hg

private theorem restrict_base (hf : IsEmbedding f) (hl : IsLocallyClosed (range f))
    {B : X → ℕ → Set X} (ha : ∀ x, Antitone (B x))
    (ho : ∀ U, IsOpen U ↔ ∀ x ∈ U, ∃ n, B x n ⊆ U) (U : Set Y) :
    IsOpen U ↔ ∀ y ∈ U, ∃ n, f ⁻¹' B (f y) n ⊆ U := by
  constructor
  · intro h
    obtain ⟨V, hv, rfl⟩ := hf.isInducing.isOpen_iff.mp h
    intro y hy
    obtain ⟨n, hn⟩ := (ho V).mp hv _ hy
    exact ⟨n, preimage_mono hn⟩
  intro h
  let V := f '' U ∪ (closure (range f))ᶜ
  have hv : IsOpen V := by
    apply (ho V).mpr
    rintro x (⟨y, hy, rfl⟩ | hx)
    · obtain ⟨m, hm⟩ := h y hy
      obtain ⟨n, hn⟩ := (ho _).mp hl.isOpen_coborder _ (subset_coborder (mem_range_self y))
      refine ⟨max m n, fun z hz ↦ ?_⟩
      by_cases hcl : z ∈ closure (range f)
      · obtain ⟨w, rfl⟩ := mem_coborder_iff_imp.mp (hn (ha _ (le_max_right _ _) hz)) hcl
        exact Or.inl (mem_image_of_mem _ (hm (ha _ (le_max_left _ _) hz)))
      exact Or.inr hcl
    obtain ⟨n, hn⟩ := (ho _).mp isClosed_closure.isOpen_compl x hx
    exact ⟨n, hn.trans subset_union_right⟩
  have he : f ⁻¹' V = U := by
    ext y
    exact ⟨fun h ↦ hf.injective.mem_set_image.mp (h.resolve_right
      (fun hn ↦ hn (subset_closure (mem_range_self y)))), fun h ↦ Or.inl (mem_image_of_mem _ h)⟩
  rw [← he]
  exact hv.preimage hf.continuous

/-- Restrict the decreasing sequences of a countable weak base. -/
public theorem weaklyFirstCountable [h : Weak X] (hf : IsEmbedding f)
    (hl : IsLocallyClosed (range f)) : Weak Y := by
  obtain ⟨B, hr, ha, ho⟩ := h.out
  exact ⟨fun y n ↦ f ⁻¹' B (f y) n, fun y n ↦ hr _ n,
    fun y _ _ h ↦ preimage_mono (ha _ h), restrict_base hf hl ha ho⟩

/-- Symmetric balls keep both symmetry and the diagonal condition on restriction. -/
public theorem symmetrizable [h : Develop.Symmetrizable X] (hf : IsEmbedding f)
    (hl : IsLocallyClosed (range f)) : Develop.Symmetrizable Y := by
  obtain ⟨B, hr, hs, ha, hd, ho⟩ := h.out
  exact ⟨fun n y ↦ f ⁻¹' B n (f y), fun n y ↦ hr n _, fun n y z ↦ hs n _ _,
    fun y _ _ h ↦ preimage_mono (ha _ h), fun y z h ↦ hf.injective (hd _ _ h),
    restrict_base hf hl (B := fun x n ↦ B n x) ha ho⟩

/-- A transfinite sequence in the closure converging in the image is eventually in the image. -/
public theorem pseudoradial [h : Pseudo X] (hf : IsEmbedding f)
    (hl : IsLocallyClosed (range f)) : Pseudo Y := by
  constructor
  intro A ha
  let D := closure (range f) \ (f '' Aᶜ)
  have hc : IsClosed D := by
    apply h.out
    intro S _ _ _ hs x ht
    refine ⟨isClosed_closure.mem_of_tendsto ht (Eventually.of_forall fun i ↦ (hs i.property).1), ?_⟩
    rintro ⟨y, hy, rfl⟩
    have ht' := ht.eventually
      (hl.isOpen_coborder.eventually_mem (subset_coborder (mem_range_self y)))
    obtain ⟨a, htail⟩ := eventually_atTop.1 ht'
    have mem (i : S) : (max a i).val ∈ range f :=
      mem_coborder_iff_imp.mp (htail _ (le_max_left a i)) (hs (max a i).property).1
    choose g hg using mem
    apply hy
    refine ha.mem (f := g) (fun i ↦ ?_) (hf.tendsto_nhds_iff.mpr ?_)
    · by_contra hn
      exact (hs (max a i).property).2 ⟨g i, hn, hg i⟩
    · have hm : Tendsto (max a) atTop atTop :=
        tendsto_atTop_mono (fun i ↦ le_max_right a i) tendsto_id
      exact (ht.comp hm).congr (fun i ↦ (hg i).symm)
  have he : f ⁻¹' D = A := by
    ext y
    change (f y ∈ closure (range f) ∧ f y ∉ f '' Aᶜ) ↔ _
    simp [subset_closure (mem_range_self y), hf.injective.mem_set_image]
  rw [← he]
  exact hc.preimage hf.continuous

end TopologyByExample.Subspaces
