/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CantorTreeBiconnected
public import TopologyByExample.Theorems.BaireSouslin
public import TopologyByExample.Theorems.MillerStageCurves
import TopologyByExample.Theorems.Category
import Mathlib.Topology.Maps.Proper.Basic

/-!
# A descriptive obstruction for the planar carrier

The Baire property of the subspace in its own topology forces a strong failure of
definability in the ambient continuum when the subspace meets each composant countably.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology Filter MeasureTheory TopologicalSpace

namespace TopologyByExample.LiphamComplexity

variable {X : Type*} [TopologicalSpace X] {S : Set X}

/-- A residual set restricts to a residual set on a dense subspace. -/
theorem tendsto_residual_subtype (hd : Dense S) :
    Tendsto (Subtype.val : S → X) (residual S) (residual X) := by
  apply le_countableGenerate_iff_of_countableInterFilter.mpr
  rintro t ⟨ht, htd⟩
  apply residual_of_dense_open (ht.preimage continuous_subtypeVal)
  refine dense_iff_inter_open.2 fun O hO hOne ↦ ?_
  obtain ⟨V, hV, rfl⟩ := IsInducing.subtypeVal.isOpen_iff.mp hO
  obtain ⟨z, hz⟩ := hOne
  obtain ⟨w, hw, hwV, hwt⟩ := hd.exists_mem_open (hV.inter ht)
    (htd.inter_open_nonempty V hV ⟨z.val, hz⟩)
  exact ⟨⟨w, hw⟩, hwV, hwt⟩

/-- A dense Baire subspace with the ambient Baire property is residual. -/
theorem residual_of_dense_baire [BaireSpace S] (hd : Dense S) (hs : BaireMeasurableSet S) :
    S ∈ residual X := by
  obtain ⟨U, hU, he⟩ := hs.residualEq_isOpen
  have hp : (Subtype.val : S → X) ⁻¹' U ∈ residual S := by
    filter_upwards [(tendsto_residual_subtype hd).eventually he] with x hx
    exact hx.mp x.property
  have hu : Dense U := by
    apply (hd.denseRange_subtypeVal.dense_image continuous_subtypeVal
      (dense_of_mem_residual hp)).mono
    exact image_preimage_subset _ _
  filter_upwards [he, residual_of_dense_open hU hu] with x hx h
  exact hx.mpr h

open MillerPlane

/-- In this continuum, countable intersections with composants preclude the ambient
Baire property for any dense Baire subspace. -/
theorem no_baire_property {M : Set carrier} [BaireSpace M] (hd : Dense M)
    (hc : ∀ p : carrier, (M ∩ composant p).Countable) : ¬BaireMeasurableSet M := by
  intro h
  have : BaireSpace carrier := baireSpace_of_dense hd
  obtain ⟨G, hG, hg, hgd⟩ := mem_residual.mp (residual_of_dense_baire hd h)
  exact not_isGδ_of_dense_countable_composant_intersections hgd
    (fun p ↦ (hc p).mono (inter_subset_inter hG Subset.rfl)) hg

end TopologyByExample.LiphamComplexity

namespace TopologyByExample.MetricZFC

/-- The chosen planar carrier does not have the Baire property in the bucket handle. -/
theorem planar_no_baire_property : ¬BaireMeasurableSet plan.points :=
  LiphamComplexity.no_baire_property (plan.D.dense.mono plan.sub)
    (plan.countable_inter exists_plan.choose_spec.1)

/-- Neither side of the planar carrier is analytic in the bucket handle. -/
theorem planar_neither_analytic_nor_coanalytic :
    ¬AnalyticSet plan.points ∧ ¬AnalyticSet plan.pointsᶜ :=
  ⟨fun h ↦ planar_no_baire_property (baireMeasurableSet_of_analytic h),
    fun h ↦ planar_no_baire_property (baireMeasurableSet_of_analytic h).of_compl⟩


/-- Even as an abstract space, the nonseparable complete example is not a
continuous image of a Polish space. -/
theorem amalgam_not_analytic : ¬AnalyticSet (univ : Set Amalgam) := by
  intro h
  obtain ⟨P, _, _, f, hf, he⟩ := analyticSet_iff_exists_polishSpace_range.mp h
  exact amalgam_not_separable ((range_eq_univ.mp he).denseRange.separableSpace hf)

/-- No subspace of a second countable space can realize the amalgam. -/
theorem amalgam_no_embedding {Y : Type*} [TopologicalSpace Y] [SecondCountableTopology Y]
    (f : Amalgam → Y) : ¬IsEmbedding f := by
  intro hf
  have : SecondCountableTopology Amalgam := hf.isInducing.secondCountableTopology
  exact amalgam_not_separable inferInstance

end TopologyByExample.MetricZFC

namespace TopologyByExample.LiphamComplexity

variable {P Y : Type*} [TopologicalSpace P] [TopologicalSpace Y]
  {A : Set P} {B : Set Y}

/- As in `Unknot.graph_eq`, on the domain of the homeomorphism there is no
extra point in any fibre of the graph closure. -/
private theorem fibre_eq [T2Space Y] (e : A ≃ₜ B) {x : A} {y : Y}
    (hg : (x.val, y) ∈ closure (range fun z : A ↦ (z.val, (e z).val))) :
    y = (e x).val := by
  by_contra hn
  obtain ⟨U, V, hu, hv, hy, hx, hd⟩ := t2_separation hn
  obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp
    (hv.preimage (continuous_subtypeVal.comp e.continuous))
  have hxw : x.val ∈ W := show x ∈ Subtype.val ⁻¹' W from he.symm ▸ hx
  obtain ⟨_, ⟨hz, hz'⟩, z, rfl⟩ := mem_closure_iff.mp hg _ (hw.prod hu) ⟨hxw, hy⟩
  exact disjoint_left.mp hd hz' (show z ∈ (Subtype.val ∘ e) ⁻¹' V from he ▸ hz)

/-- Given an analytic subset of the second factor, projecting its part of a
closed relation onto a Polish first factor gives an analytic set. -/
theorem analytic_projection [PolishSpace P] {G : Set (P × Y)} (hg : IsClosed G)
    {C : Set Y} (hc : AnalyticSet C) : AnalyticSet {x | ∃ y ∈ C, (x, y) ∈ G} := by
  obtain ⟨Z, _, _, f, hf, rfl⟩ := analyticSet_iff_exists_polishSpace_range.mp hc
  let g := fun t : P × Z ↦ (t.1, f t.2)
  have hgc : Continuous g := continuous_fst.prodMk (hf.comp continuous_snd)
  have he : {x | ∃ y ∈ range f, (x, y) ∈ G} = Prod.fst '' (g ⁻¹' G) := by
    ext x
    constructor
    · rintro ⟨y, ⟨z, rfl⟩, h⟩
      exact ⟨(x, z), h, rfl⟩
    · rintro ⟨⟨x, z⟩, h, rfl⟩
      exact ⟨f z, mem_range_self _, h⟩
  rw [he]
  exact (hg.preimage hgc).analyticSet.image_of_continuous continuous_fst

/-- If a dense subspace of a Polish space has a coanalytic presentation in
a compact Hausdorff space, it is coanalytic already in the original space. -/
theorem coanalytic_of_homeomorph [PolishSpace P] [T2Space Y] [CompactSpace Y]
    (hd : Dense A) (e : A ≃ₜ B) (hb : AnalyticSet Bᶜ) : AnalyticSet Aᶜ := by
  let G := closure (range fun z : A ↦ (z.val, (e z).val))
  have hc : IsClosed (Prod.fst '' G) := isClosedMap_fst_of_compactSpace _ isClosed_closure
  have hs : A ⊆ Prod.fst '' G := fun x hx ↦
    ⟨_, subset_closure (mem_range_self (⟨x, hx⟩ : A)), rfl⟩
  have he : Aᶜ = {x | ∃ y ∈ Bᶜ, (x, y) ∈ G} := by
    ext x
    constructor
    · intro hx
      obtain ⟨⟨x, y⟩, hxy, rfl⟩ := closure_minimal hs hc (hd x)
      refine ⟨y, ?_, hxy⟩
      intro hy
      have hswap : MapsTo Prod.swap (range fun z : A ↦ (z.val, (e z).val))
          (range fun z : B ↦ (z.val, (e.symm z).val)) := by
        rintro _ ⟨z, rfl⟩
        exact ⟨e z, by simp⟩
      have hy' := fibre_eq e.symm (x := ⟨y, hy⟩) (y := x) (hswap.closure continuous_swap hxy)
      exact hx (hy'.symm ▸ (e.symm ⟨y, hy⟩).property)
    · rintro ⟨y, hy, h⟩ hx
      exact hy ((fibre_eq e (x := ⟨x, hx⟩) h).symm ▸ (e ⟨x, hx⟩).property)
  rw [he]
  exact analytic_projection isClosed_closure hb

end TopologyByExample.LiphamComplexity

namespace TopologyByExample.MetricZFC

/-- Nonanalyticity persists under any homeomorphic presentation. -/
theorem planar_copy_not_analytic {Y : Type*} [TopologicalSpace Y] {B : Set Y}
    (e : Planar ≃ₜ B) : ¬AnalyticSet B := by
  intro hb
  obtain ⟨Z, _, _, f, hf, he⟩ := analyticSet_iff_exists_polishSpace_range.mp hb
  let g : Z → B := fun z ↦ ⟨f z, he.subset (mem_range_self z)⟩
  have hg : Continuous g := hf.subtype_mk _
  have hsu : Function.Surjective g := by
    intro y
    obtain ⟨z, hz⟩ := he.symm.subset y.property
    exact ⟨z, Subtype.ext hz⟩
  have h := analyticSet_range_of_polishSpace
    (continuous_subtypeVal.comp (e.symm.continuous.comp hg))
  rw [(e.symm.surjective.comp hsu).range_comp, Subtype.range_val] at h
  exact planar_neither_analytic_nor_coanalytic.1 h

/-- In particular, every copy in a Hilbert cube is neither analytic nor coanalytic. -/
theorem planar_copy_neither_analytic_nor_coanalytic {Y : Type*}
    [TopologicalSpace Y] [T2Space Y] [CompactSpace Y] {B : Set Y} (e : Planar ≃ₜ B) :
    ¬AnalyticSet B ∧ ¬AnalyticSet Bᶜ :=
  ⟨planar_copy_not_analytic e, fun h ↦ planar_neither_analytic_nor_coanalytic.2
    (LiphamComplexity.coanalytic_of_homeomorph (plan.D.dense.mono plan.sub) e h)⟩

end TopologyByExample.MetricZFC
