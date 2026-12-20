/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.ConeAlpha
public import TopologyByExample.Slices.Dispersion.ConeArcs
import all TopologyByExample.Slices.Dispersion.CornerProfile
import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import TopologyByExample.Theorems.PolishSpacesOperators
import Mathlib.Topology.Order.IsLocallyClosed

/-!
# The two-exception cone isolates the subparacompactness sign

The positive cylinder detects category and supplies a π-base. The top
copy of the cube retains the two-point obstruction to order-one refinements
and the obstruction to a countable dispersion set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.PilotCone

open Pilot UniformCone CWComplexes LocalHomotopy

/-- The two exceptional points retain their common intersection obstruction
in any T₁ space admitting a continuous injection from the modified cube. -/
theorem not_subparacompact_of_base {X : Type} [TopologicalSpace X] [T1Space X]
    {f : Base → X} (hf : Continuous f) (hi : Function.Injective f) :
    ¬SubparacompactSpace X := by
  let u := PilotCorner.up .double
  apply not_subpara_of_common_point (p := f (u 0)) (q := f (u 1))
    (hi.ne ((WithTopology.toTopology_injective _).ne zero_ne_one))
  intro A B ha hb
  let D (n : ℕ) := {t : I | f (u (fun _ ↦ t)) ∉ A n ∨ f (u (fun _ ↦ t)) ∉ B n}
  have hc : (⋃ n, D n).Countable := by
    refine countable_iUnion fun n ↦ ?_
    have hs := (PilotCorner.small_of_mem_nhds (r := .double) (x := 0) (Or.inl rfl)
      (hf.continuousAt.preimage_mem_nhds (ha n))).1.diagonal
    have ht := (PilotCorner.small_of_mem_nhds (r := .double) (x := 1) (Or.inr ⟨rfl, rfl⟩)
      (hf.continuousAt.preimage_mem_nhds (hb n))).1.diagonal
    exact hs.union ht
  obtain ⟨t, _, ht⟩ := not_subset.mp fun h ↦
    PilotCorner.open_uncountable isOpen_univ univ_nonempty (hc.mono h)
  refine ⟨f (u (fun _ ↦ t)), fun n ↦ ⟨?_, ?_⟩⟩
  · exact by_contra fun h ↦ ht (mem_iUnion.mpr ⟨n, Or.inl h⟩)
  · exact by_contra fun h ↦ ht (mem_iUnion.mpr ⟨n, Or.inr h⟩)

/-- The top slice obstructs subparacompactness. -/
theorem not_subparacompact : ¬SubparacompactSpace Space :=
  not_subparacompact_of_base continuous_base isEmbedding_base.injective

/-- The top slice also obstructs countable dispersion. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet Space :=
  no_dispersion_of_embedding isEmbedding_base (PilotCorner.not_hasCountableDispersionSet .double)

private theorem baire_cylinder : BaireSpace (Base × ConeHeight) := by
  let f : PilotCorner.Cube × ConeHeight → Base × ConeHeight :=
    Prod.map (PilotCorner.up .double) id
  have hf : Continuous f := PilotCorner.continuous_up.prodMap continuous_id
  have : LocallyCompactSpace ConeHeight := isLocallyClosed_Ioc.locallyCompactSpace
  constructor
  intro U ho hd
  have h (n : ℕ) : Dense (f ⁻¹' U n) := by
    refine dense_iff_inter_open.mpr ?_
    rintro V hv ⟨⟨x, y⟩, hxy⟩
    obtain ⟨P, Q, hp, hq, hx, hy, hs⟩ := isOpen_prod_iff.mp hv x y hxy
    have hp' := PilotCorner.punctured_open (r := .double) hp
    have hne := PilotCorner.punctured_nonempty (r := .double) hp ⟨x, hx⟩
    obtain ⟨⟨u, v⟩, hu, hv⟩ := (hd n).inter_open_nonempty _
      (hp'.prod hq) (hne.prod ⟨y, hy⟩)
    exact ⟨(PilotCorner.down u, v), hs ⟨hu.1.1, hu.2⟩, hv⟩
  have hs : Function.Surjective f :=
    fun z ↦ ⟨(PilotCorner.down z.1, z.2), rfl⟩
  have he := dense_iInter_of_isOpen_nat (fun n ↦ (ho n).preimage hf) h
  rw [← preimage_iInter] at he
  exact (hs.denseRange.dense_image hf he).mono (image_preimage_subset _ _)

/-- The cylinder is dense open and Baire. -/
theorem baireSpace : BaireSpace Space := by
  have := baire_cylinder
  constructor
  intro U ho hd
  have h := dense_iInter_of_isOpen_nat (fun n ↦ (ho n).preimage continuous_of)
    (fun n ↦ Dense.preimage (hd n) isOpenEmbedding_of.isOpenMap)
  rw [← preimage_iInter] at h
  exact (dense_of.dense_image continuous_of h).mono (image_preimage_subset _ _)

/-- A product π-base on the cylinder is a π-base on the entire cone. -/
theorem countablePiWeight : CountablePiWeight Space := by
  have h : CountablePiWeight (Base × ConeHeight) :=
    (PilotCorner.countablePiWeight .double).prod CountablePiWeight.of_second
  obtain ⟨B, ⟨hb, hr⟩, hc⟩ := h.out
  refine ⟨_, ⟨?_, ?_⟩, hc.image (Set.image of)⟩
  · rintro _ ⟨b, hbb, rfl⟩
    exact ⟨isOpen_image_of (hb b hbb).1, (hb b hbb).2.image _⟩
  intro U ho hn
  obtain ⟨_, hu, ⟨x, rfl⟩⟩ := dense_of.inter_open_nonempty U ho hn
  obtain ⟨b, hbb, hs⟩ := hr _ (ho.preimage continuous_of) ⟨x, hu⟩
  exact ⟨_, mem_image_of_mem _ hbb, image_subset_iff.mpr hs⟩

/-- Adding the apex to the countable-dimensional cylinder costs one singleton. -/
theorem countableDimensionalSpace : CountableDimensionalSpace Space := by
  have := PilotCorner.countableDimensionalSpace .double
  have : EmbeddableInRealLine ConeHeight := ⟨Subtype.val, IsEmbedding.subtypeVal⟩
  have : CountableDimensionalSpace ConeHeight :=
    PolishSpaces.embeddableInRealLine_countableDimensional
  have h : CountableDimensionalSpace (Base × ConeHeight) := PolishSpaces.prod_countableDimensional
  obtain ⟨A, ha, hz⟩ := h.out
  let B : ℕ → Set Space
    | 0 => {apex}
    | n + 1 => of '' A n
  refine ⟨B, eq_univ_of_forall fun z ↦ ?_, ?_⟩
  · cases z with
    | none => exact mem_iUnion.mpr ⟨0, rfl⟩
    | some p =>
      obtain ⟨n, hn⟩ := mem_iUnion.mp (ha.symm.subset (mem_univ p))
      exact mem_iUnion.mpr ⟨n + 1, ⟨p, hn, rfl⟩⟩
  · rintro (_ | n)
    · change ZeroDimensionalSpace ({apex} : Set Space)
      infer_instance
    exact (Homeomorph.zeroDimensionalSpace_iff
      (isOpenEmbedding_of.isEmbedding.homeomorphImage (A n))).mp (hz n)

/-- A cylinder basis and countably many strips suffice. -/
theorem weightAtMostContinuum : WeightAtMostContinuum Space :=
  CompactHausdorff.uniformCone_weightAtMostContinuum_iff.mpr
    (PilotCorner.weightAtMostContinuum .double)

/-- The two-exception cone is a compact contractible fixed-point piece with
no cut point, failing subparacompactness. -/
theorem piece : Piece Space True True True False True False := by
  have := contractibleSpace
  exact ⟨alphaOne, iff_true_intro baireSpace, countableDimensionalSpace, countablePiWeight,
    not_hasCountableDispersionSet, iff_true_intro locallyArcConnectedSpace,
    iff_true_intro (semi_of_weak weak_of_contractible), strong_of_paracompact,
    iff_false_intro not_subparacompact, contractible_simplyConnected, contractible_acyclic,
    weightAtMostContinuum, iff_true_intro arcConnectedSpace, fixedPointProperty,
    iff_false_intro not_hasCutPoint⟩

/-- All sixteen signs of the cone in the dispersion pilot. -/
theorem row : Row Space True True True False True False := piece.row

end TopologyByExample.PilotCone
