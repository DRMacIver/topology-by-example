/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Weak
import all TopologyByExample.Slices.Dispersion.Star
import all TopologyByExample.Slices.Dispersion.TailCover
import TopologyByExample.Spaces.StarPiBase
import TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Theorems.CWNormal
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.PiBases
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.TinyBundle057

/-!
# A thickened weak star failing α₁

Crossing the weak star with the interval removes every cut point while
retaining the obstruction to α₁. The spoke squares are a countable closed
cover by compact metrizable spaces. The radial contraction fixes the marked
point throughout.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Topology Function TopologicalSpace Filter
open Set hiding center
open scoped unitInterval

namespace TopologyByExample.PilotWeak

open CWStar CWComplexes PolishSpaces

/-- The product is nondegenerate already on the central interval. -/
theorem nontrivial : Nontrivial Space := ⟨⟨root, (center, 1),
  fun he ↦ zero_ne_one (congrArg Prod.snd he)⟩⟩

/-- The marked point is closed. -/
theorem closed_root : IsClosed ({root} : Set Space) := isClosed_singleton

/-- The height and each of the countably many spoke coordinates vanish exactly
at the marked point. -/
theorem isGδ_root : IsGδ ({root} : Set Space) := by
  have he : ({root} : Set Space) = (Prod.snd ⁻¹' {0}) ∩
      ⋂ i : ℕ, (retract i ∘ Prod.fst) ⁻¹' {0} := by
    ext x
    constructor
    · rintro rfl
      exact ⟨rfl, mem_iInter.mpr fun _ ↦ rfl⟩
    rintro ⟨ht, hx⟩
    refine Prod.ext ?_ ht
    obtain ⟨i, u, hu⟩ := PilotStar.cover x.1
    have h : retract i x.1 = 0 := mem_iInter.mp hx i
    rw [← hu, retract_spoke_self] at h
    rw [← hu, h, spoke_zero]; rfl
  rw [he]
  exact ((IsGδ.singleton _).preimage continuous_snd).inter (IsGδ.iInter fun i ↦
    (IsGδ.singleton _).preimage ((continuous_retract i).comp continuous_fst))

/-- Simultaneous contraction of the spokes and interval, stationary at the root. -/
def contraction : (ContinuousMap.const Space root).HomotopyRel (ContinuousMap.id Space) {root} where
  toFun p := (scale p.1 p.2.1, Icc.convexComb 0 p.2.2 p.1)
  continuous_toFun := (continuous_scale.comp (continuous_fst.prodMk
    (continuous_fst.comp continuous_snd))).prodMk (Icc.continuous_convexComb_prod.comp
      (continuous_const.prodMk ((continuous_snd.comp continuous_snd).prodMk continuous_fst)))
  map_zero_left := by
    rintro ⟨x, t⟩
    cases x <;> simp [scale, spoke, root]
  map_one_left := by
    rintro ⟨x, t⟩
    obtain ⟨i, u, rfl⟩ := PilotStar.cover x
    simp [scale_spoke]
  prop' := by
    rintro t y (rfl : y = root)
    exact Prod.ext rfl (Icc.convexComb_eq _ _)

/-- The weak star embeds as a horizontal section, witnessing failure of α₁. -/
theorem not_alphaOne : ¬ Alpha.Space .one Space :=
  fun _ ↦ PilotStar.not_alphaOne (Alpha.of_embedding (isEmbedding_prodMkLeft (0 : I)))

/-- Every nonempty open set meets an open punctured spoke times the interval. -/
theorem baireSpace : BaireSpace Space := by
  refine ⟨fun U ho hd ↦ dense_iff_inter_open.mpr fun V hv hn ↦ ?_⟩
  obtain ⟨⟨x, t⟩, hx⟩ := hn
  obtain ⟨n, r, rfl⟩ := PilotStar.cover x
  have hc : Continuous (fun u ↦ (spoke n u, t)) :=
    (continuous_spoke n).prodMk continuous_const
  obtain ⟨u, hu, hne⟩ := (dense_compl_singleton (0 : I)).inter_open_nonempty _
    (hv.preimage hc) ⟨r, hx⟩
  let f := Prod.map (spoke n ∘ (Subtype.val : ({0}ᶜ : Set I) → I)) (id : I → I)
  have hf : IsOpenEmbedding f := (PilotStar.open_spoke n).prodMap IsOpenEmbedding.id
  have : LocallyCompactSpace ({0}ᶜ : Set I) := isClosed_singleton.isOpen_compl.locallyCompactSpace
  have h := dense_iInter_of_isOpen_nat (f := fun k ↦ f ⁻¹' U k)
    (fun k ↦ (ho k).preimage hf.continuous) (fun k ↦ (hd k).preimage hf.isOpenMap)
  obtain ⟨y, hy, hy'⟩ := h.inter_open_nonempty _ (hv.preimage hf.continuous)
    ⟨(⟨u, hne⟩, t), hu⟩
  exact ⟨f y, hy, mem_iInter.mpr fun k ↦ mem_iInter.mp hy' k⟩

/-- Both factors admit countable covers by zero-dimensional subspaces. -/
theorem countableDimensionalSpace : CountableDimensionalSpace Space := by
  have := PilotStar.countableDimensionalSpace
  have := unitInterval_embeddableInRealLine
  have := embeddableInRealLine_countableDimensional (X := I)
  exact prod_countableDimensional

/-- Products of countable π-bases suffice. -/
theorem countablePiWeight : CountablePiWeight Space :=
  CWStar.countablePiWeight.prod CountablePiWeight.of_second

/-- A spoke square rules out a countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬ HasCountableDispersionSet Space :=
  Pilot.no_dispersion_of_embedding ((PilotStar.closed_spoke 0).isEmbedding.prodMap IsEmbedding.id)
    Pilot.square_no_dispersion

/-- Arc connectedness follows from the path connected Hausdorff factors. -/
theorem arcConnectedSpace : ArcConnectedSpace Space := by
  have := CWStar.contractibleSpace (ι := ℕ)
  have := injectivelyPathConnectedSpace_of_t2_pathPreconnected (X := CountableStar)
  have := injectivelyPathConnectedSpace_unitInterval
  exact Pilot.arcs_prod inferInstance inferInstance

/-- The CW topology gives an open arc-connected basis even at the centre. -/
theorem locallyArcConnectedSpace : LocallyArcConnectedSpace Space := by
  have := CWStar.cwComplexSpace (ι := ℕ)
  have := cw_locallyPathConnected (X := CountableStar)
  have := locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected (X := CountableStar)
  have := locallyInjectivelyPathConnectedSpace_unitInterval
  exact Pilot.local_arcs_prod inferInstance inferInstance

/-- The regular product is a countable union of compact squares. -/
theorem stronglyParacompact : StronglyParacompactSpace Space := by
  have := CWStar.cwComplexSpace (ι := ℕ)
  have := cw_paracompact (X := CountableStar)
  have := PilotStar.sigmaCompactSpace
  exact SatV1.stronglyParacompactSpace_of_regular_lindelof

/-- The countable closed cover by spoke squares gives subparacompactness. -/
theorem subparacompact : SubparacompactSpace Space := by
  refine Pilot.subparacompact_of_closed_cover (M := fun _ ↦ I × I)
    (fun n ↦ Prod.map (spoke n) id) (fun n ↦ (PilotStar.closed_spoke n).prodMap
      IsClosedEmbedding.id) ?_ (fun _ ↦ Pilot.subparacompact_compact)
  rintro ⟨x, t⟩
  obtain ⟨i, u, rfl⟩ := PilotStar.cover x
  exact ⟨i, (u, t), rfl⟩

/-- The product is regular and separable. -/
theorem weightAtMostContinuum : WeightAtMostContinuum Space := by
  have := CWStar.cwComplexSpace (ι := ℕ)
  have := cw_paracompact (X := CountableStar)
  have := CWStar.separableSpace_countableStar
  exact CompactHausdorff.separable_regular_weightAtMostContinuum

/-- The complement of any singleton is connected by intact slices. -/
theorem punctured (p : Space) : IsPreconnected ({p}ᶜ : Set Space) := by
  have := CWStar.contractibleSpace (ι := ℕ)
  have := CWStar.nontrivial (ι := ℕ)
  exact Pilot.preconnected_punctured_prod p

/-- No cut point remains after taking the product. -/
theorem not_hasCutPoint : ¬ HasCutPoint Space := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  exact hp (punctured p)

end TopologyByExample.PilotWeak
