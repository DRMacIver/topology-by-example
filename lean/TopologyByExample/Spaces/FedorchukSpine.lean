/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CollapsedSpine
public import TopologyByExample.Spaces.PuncturedFedorchuk
import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import Mathlib.Tactic.TypeStar

/-!
# Countable tightness for the compactified collapsed spine

If the base embeds in a compact Hausdorff space of countable tightness, and the compact
factor has countable tightness too, the compactified quotient has countable tightness.
Apply this to a point deletion from Fedorchuk's compactum and the compactum itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample

namespace CollapsedSpine

private theorem countablyTight_of_countably_closed {X : Type*} [TopologicalSpace X]
    (h : ∀ A : Set X, (∀ B ⊆ A, B.Countable → closure B ⊆ A) → IsClosed A) :
    CountablyTightSpace X where
  out A x hx := by
    let S : Set X := {y | ∃ B ⊆ A, B.Countable ∧ y ∈ closure B}
    have hs : A ⊆ S := fun a ha ↦
      ⟨{a}, singleton_subset_iff.mpr ha, countable_singleton a, subset_closure rfl⟩
    refine closure_minimal hs (h _ ?_) hx
    intro B hB hc
    have : Countable B := hc.to_subtype
    choose D hd hcnt hm using fun b : B ↦ hB b.property
    have hsub : B ⊆ closure (⋃ b, D b) :=
      fun b hb ↦ closure_mono (subset_iUnion D ⟨b, hb⟩) (hm ⟨b, hb⟩)
    exact fun y hy ↦ ⟨_, iUnion_subset hd, countable_iUnion hcnt,
      closure_minimal hsub isClosed_closure hy⟩

variable {X Z F : Type*} [TopologicalSpace X] [TopologicalSpace Z] [TopologicalSpace F]
  [CountablyTightSpace F]

private theorem tight_of_embedding {e : Z → F} (he : IsEmbedding e) :
    CountablyTightSpace Z where
  out S x hx := by
    rw [he.closure_eq_preimage_closure_image] at hx
    obtain ⟨D, hd, hc, hm⟩ := CountablyTightSpace.out _ _ hx
    refine ⟨e ⁻¹' D, (preimage_mono hd).trans (preimage_image_eq _ he.injective).le,
      hc.preimage he.injective, ?_⟩
    rw [he.closure_eq_preimage_closure_image,
      image_preimage_eq_of_subset (hd.trans (image_subset_range _ _))]
    exact hm

/-- On a set admitting continuous coordinates in a compact Hausdorff space of countable
tightness, compactness follows from relative compactness of countable subsets. -/
private theorem compact_of_countable_parts [CompactSpace F] [T2Space F]
    {e : Z → F} (he : IsEmbedding e) {S : Set X} {f : X → Z} {g : Z → X}
    (hf : ContinuousOn f S) (hg : Continuous g) (hgf : Function.LeftInverse g f)
    (h : ∀ B ⊆ S, B.Countable → ∃ T ⊆ S, IsCompact T ∧ B ⊆ T) : IsCompact S := by
  have hi := he.injective.comp hgf.injective
  have hc : IsClosed ((e ∘ f) '' S) := by
    refine isClosed_of_closure_subset fun z hz ↦ ?_
    obtain ⟨D, hd, hcnt, hm⟩ := CountablyTightSpace.out _ _ hz
    obtain ⟨T, hT, ht, hs⟩ := h _ ((preimage_mono hd).trans (preimage_image_eq _ hi).le)
      (hcnt.preimage hi)
    have hct := ht.image_of_continuousOn (he.continuous.comp_continuousOn (hf.mono hT))
    have hD : D ⊆ (e ∘ f) '' T := by
      calc
        D = (e ∘ f) '' ((e ∘ f) ⁻¹' D) :=
          (image_preimage_eq_of_subset (hd.trans (image_subset_range _ _))).symm
        _ ⊆ _ := image_mono hs
    exact image_mono hT (closure_minimal hD hct.isClosed hm)
  rw [image_comp] at hc
  have ht := (he.isCompact_iff.mpr hc.isCompact).image hg
  simpa only [← image_comp, hgf.id, image_id] using ht

variable {Y K : Type*} [TopologicalSpace Y] [TopologicalSpace K] (y₀ : Y) (p : K)

/-- The usual product coordinates are continuous off the collapsed fibre. -/
private theorem continuousOn_coords [T1Space K] :
    ContinuousOn (fun z : Space y₀ p ↦ (z.base, z.height)) {z | z.height ≠ p} := by
  apply (continuousOn_open_iff
    (isClosed_singleton.isOpen_compl.preimage (continuous_height y₀ p))).mpr
  intro V hV
  apply isOpen_coinduced.mpr
  have he : collapse y₀ p ⁻¹'
      (Space.height ⁻¹' ({p}ᶜ : Set K) ∩ (fun z ↦ (z.base, z.height)) ⁻¹' V) =
      Prod.snd ⁻¹' ({p}ᶜ : Set K) ∩ V := by
    ext z
    by_cases hz : z.2 = p <;> simp [collapse, hz]
  rw [he]
  exact (isClosed_singleton.isOpen_compl.preimage continuous_snd).inter hV

variable [CompactSpace F] [T2Space F] [CompactSpace K] [T2Space K] [CountablyTightSpace K]

/-- Countable tightness passes to the one-point compactification of the quotient when
the base embeds in a compact Hausdorff space of countable tightness. -/
theorem countablyTightSpace_onePoint {e : Y → F} (he : IsEmbedding e) :
    CountablyTightSpace (OnePoint (Space y₀ p)) := by
  have : CountablyTightSpace (F × K) := CompactHausdorff.product_countablyTight_of_compact_t2
  have hi := he.prodMap (IsEmbedding.id (X := K))
  have : CountablyTightSpace (Y × K) := tight_of_embedding hi
  apply countablyTight_of_countably_closed
  intro A hA
  let j : Space y₀ p → OnePoint (Space y₀ p) := (↑)
  let S := j ⁻¹' A
  have hS : IsClosed S := by
    apply isClosed_coinduced.mpr
    apply isClosed_of_closure_subset
    intro z hz
    obtain ⟨D, hd, hc, hm⟩ := CountablyTightSpace.out _ _ hz
    have ht : Continuous (j ∘ collapse y₀ p) := continuous_coe.comp (continuous_collapse _ _)
    exact hA _ (image_subset_iff.mpr hd) (hc.image (j ∘ collapse y₀ p))
      (image_closure_subset_closure_image ht (mem_image_of_mem _ hm))
  by_cases ha : ∞ ∈ A
  · exact (isClosed_iff_of_mem ha).mpr hS
  refine (isClosed_iff_of_notMem ha).mpr ⟨hS, ?_⟩
  have haway (E : Set (Space y₀ p)) (heS : E ⊆ S) (hc : IsClosed E)
      (hn : apex y₀ p ∉ E) : IsCompact E := by
    have hsub : E ⊆ {z : Space y₀ p | z.height ≠ p} := by
      intro z hz heq
      exact hn ((show z = apex y₀ p from Space.ext (z.spine heq) heq) ▸ hz)
    refine compact_of_countable_parts hi ((continuousOn_coords y₀ p).mono hsub)
      (continuous_collapse _ _) (collapse_coords _ _) ?_
    intro B hb hcnt
    have hcl := hA (j '' B) (image_subset_iff.mpr (hb.trans heS)) (hcnt.image _)
    have hne : ∞ ∉ closure (j '' B) := fun h ↦ ha (hcl h)
    obtain ⟨_, hcomp⟩ := (isClosed_iff_of_notMem hne).mp isClosed_closure
    refine ⟨j ⁻¹' closure (j '' B), ?_, hcomp, fun z hz ↦ subset_closure (mem_image_of_mem _ hz)⟩
    rw [← IsEmbedding.closure_eq_preimage_closure_image isOpenEmbedding_coe.isEmbedding]
    exact closure_minimal hb hc
  by_cases hmem : apex y₀ p ∈ S
  · classical
    refine isCompact_iff_finite_subcover.mpr fun {ι} U ho hcov ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hmem)
    have hrem := haway (S ∩ (U i)ᶜ) inter_subset_left
      (hS.inter (ho i).isClosed_compl) (fun h ↦ h.2 hi)
    obtain ⟨t, ht⟩ := hrem.elim_finite_subcover U ho (inter_subset_left.trans hcov)
    refine ⟨insert i t, fun z hz ↦ ?_⟩
    by_cases hzi : z ∈ U i
    · exact mem_biUnion (Finset.mem_insert_self _ _) hzi
    obtain ⟨k, hk, hkz⟩ := mem_iUnion₂.mp (ht ⟨hz, hzi⟩)
    exact mem_biUnion (Finset.mem_insert_of_mem hk) hkz
  exact haway S Subset.rfl hS hmem

end CollapsedSpine

namespace FedorchukSpine

open OrdinalCombinatorics PuncturedFedorchuk
variable (d : Diamond)

/-- A representative in the punctured compactum for the collapsed fibre. -/
def chosen : PuncturedFedorchuk.Space d :=
  ⟨(exists_ne (point d)).choose, (exists_ne (point d)).choose_spec⟩

/-- The one-point compactification after collapsing the spine in the product of
Fedorchuk's punctured compactum and the compactum itself. -/
abbrev Space := OnePoint (CollapsedSpine.Space (chosen d) (point d))

/-- The one-point compactification is compact. -/
theorem compactSpace : CompactSpace (Space d) := inferInstance

/-- The compactification is KC by compact generation of the quotient. -/
theorem kcSpace : KCSpace (Space d) :=
  CollapsedSpine.kcSpace_onePoint _ _

/-- Sequential discreteness survives the collapse and the compactification. -/
theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace (Space d) :=
  CollapsedSpine.sequentiallyDiscreteSpace_onePoint _ _

/-- Both factors embed in compact Hausdorff spaces of countable tightness. -/
theorem countablyTightSpace : CountablyTightSpace (Space d) := by
  have := Fedorchuk.countablyTightSpace d
  exact CollapsedSpine.countablyTightSpace_onePoint _ _ IsEmbedding.subtypeVal

/-- The chosen nonisolated point is approached by a countable set, preventing
local compactness at the collapsed fibre and Hausdorffness after compactification. -/
theorem not_t2Space : ¬T2Space (Space d) := by
  have hp : point d ∈ closure ({point d}ᶜ : Set (Fedorchuk.Space d)) := by
    rw [closure_compl, mem_compl_iff]
    intro h
    apply (exists_point d).choose_spec
    exact isOpen_iff_mem_nhds.mpr fun x hx ↦ by
      obtain rfl := mem_singleton_iff.mp hx
      exact mem_interior_iff_mem_nhds.mp h
  obtain ⟨B, hB, hc, hb⟩ := (Fedorchuk.countablyTightSpace d).out _ _ hp
  have hne : B.Nonempty := by
    by_contra! h
    simp [h] at hb
  obtain ⟨b, rfl⟩ := hc.exists_eq_range hne
  exact CollapsedSpine.not_t2Space_onePoint _ _ (PuncturedFedorchuk.not_compactSpace d)
    b (fun n ↦ hB (mem_range_self n)) hb

end FedorchukSpine
end TopologyByExample
