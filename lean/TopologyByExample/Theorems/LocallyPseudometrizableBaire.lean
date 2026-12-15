/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Inseparable
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.SigmaDiscreteBase

/-!
# Locally pseudometrizable spaces: Baire category, and developable spaces

A weakly locally compact space in which every point has an open neighbourhood that is regular as
a subspace is a Baire space. Locally pseudometrizable spaces satisfy the local regularity
hypothesis, and so do the first countable spaces of the classes treated here: first countable
hemicompact spaces, and `k_{ω,1}`-spaces, are weakly locally compact once one passes to the
Kolmogorov quotient.

A developable collectionwise normal space has a σ-discrete, hence σ-locally finite, base.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace TopologyByExample.CompactTests

namespace TopologyByExample.SatK

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The local regularity condition on an open set `U`: closed-in-`U` neighbourhoods are cofinal
around each of its points. -/
def LocallyRegularOn (U : Set X) : Prop :=
  ∀ y ∈ U, ∀ O ∈ 𝓝 y, ∃ V ∈ 𝓝 y, closure V ∩ U ⊆ O

/-- An open regular subspace satisfies the local regularity condition. -/
theorem locallyRegularOn_of_regularSpace {U : Set X} (hU : IsOpen U) [RegularSpace U] :
    LocallyRegularOn U := by
  intro y hy O hO
  have hO' : (Subtype.val ⁻¹' O : Set U) ∈ 𝓝 (⟨y, hy⟩ : U) :=
    (continuous_subtypeVal.tendsto _) hO
  obtain ⟨C, ⟨hC, hCc⟩, hCO⟩ := (closed_nhds_basis (⟨y, hy⟩ : U)).mem_iff.mp hO'
  refine ⟨Subtype.val '' C, hU.isOpenMap_subtypeVal.image_mem_nhds hC, ?_⟩
  rintro z ⟨hzc, hzU⟩
  have hz : (⟨z, hzU⟩ : U) ∈ closure C :=
    closure_subtype.mpr (by simpa [Set.image_image] using hzc)
  exact hCO (hCc.closure_eq ▸ hz)

/-- Each point of a locally pseudometrizable space has an open neighbourhood satisfying the local
regularity condition. -/
theorem exists_locallyRegularOn [LocallyPseudoMetrizableSpace X] (x : X) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ LocallyRegularOn U := by
  obtain ⟨s, hs, hm⟩ := LocallyPseudoMetrizableSpace.out (X := X) x
  have hr : RegularSpace s := inferInstance
  have : RegularSpace (interior s) :=
    (Topology.IsEmbedding.inclusion (interior_subset : interior s ⊆ s)).isInducing.regularSpace
  exact ⟨interior s, isOpen_interior, mem_interior_iff_mem_nhds.mpr hs,
    locallyRegularOn_of_regularSpace isOpen_interior⟩

/-- The inductive step of the Baire argument: given finitely many locally regular open sets,
every nonempty open set contains a smaller nonempty open set whose closure meets their union
inside the original set and a given dense open set. -/
theorem exists_step {t : Finset X} {U : X → Set X} (hU : ∀ x ∈ t, IsOpen (U x))
    (hR : ∀ x ∈ t, LocallyRegularOn (U x)) {V G : Set X} (hV : IsOpen V) (hVn : V.Nonempty)
    (hG : IsOpen G) (hGd : Dense G) :
    ∃ V' : Set X, IsOpen V' ∧ V'.Nonempty ∧ V' ⊆ V ∧
      closure V' ∩ (⋃ x ∈ t, U x) ⊆ V ∩ G := by
  classical
  induction t using Finset.induction_on with
  | empty => exact ⟨V, hV, hVn, subset_rfl, by simp⟩
  | insert a t ha ih =>
    obtain ⟨V', hV'o, hV'n, hV'V, hV'c⟩ :=
      ih (fun x hx ↦ hU x (Finset.mem_insert_of_mem hx))
        (fun x hx ↦ hR x (Finset.mem_insert_of_mem hx))
    rw [Finset.set_biUnion_insert]
    have hUa : IsOpen (U a) := hU a (Finset.mem_insert_self _ _)
    by_cases hmeet : (V' ∩ U a).Nonempty
    · obtain ⟨y, ⟨hyV', hyUa⟩, hyG⟩ :=
        hGd.inter_open_nonempty (V' ∩ U a) (hV'o.inter hUa) hmeet
      have hA : IsOpen (V' ∩ G) := hV'o.inter hG
      obtain ⟨W, hW, hWA⟩ := hR a (Finset.mem_insert_self _ _) y hyUa (V' ∩ G)
        (hA.mem_nhds ⟨hyV', hyG⟩)
      refine ⟨interior W ∩ (V' ∩ G), isOpen_interior.inter hA,
        ⟨y, mem_interior_iff_mem_nhds.mpr hW, hyV', hyG⟩,
        inter_subset_right.trans (inter_subset_left.trans hV'V), ?_⟩
      rintro z ⟨hzc, hzU | hzU⟩
      · have h1 : z ∈ V' ∩ G :=
          hWA ⟨closure_mono (inter_subset_left.trans interior_subset) hzc, hzU⟩
        exact ⟨hV'V h1.1, h1.2⟩
      · exact hV'c ⟨closure_mono (inter_subset_right.trans inter_subset_left) hzc, hzU⟩
    · refine ⟨V', hV'o, hV'n, hV'V, ?_⟩
      rintro z ⟨hzc, hzU | hzU⟩
      · exfalso
        obtain ⟨w, hw, hwU⟩ := mem_closure_iff_nhds.mp hzc (U a) (hUa.mem_nhds hzU)
        exact hmeet ⟨w, hwU, hw⟩
      · exact hV'c ⟨hzc, hzU⟩

/-- A weakly locally compact space in which every point has an open locally regular neighbourhood
is a Baire space. -/
theorem baireSpace_of_locallyRegularOn [WeaklyLocallyCompactSpace X]
    (h : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ LocallyRegularOn U) : BaireSpace X := by
  classical
  refine ⟨fun f hfo hfd ↦ ?_⟩
  rw [dense_iff_inter_open]
  intro W hWo hWn
  obtain ⟨x, hxW⟩ := hWn
  obtain ⟨K, hKc, hKx⟩ := exists_compact_mem_nhds x
  choose! U hUo hUx hUr using h
  obtain ⟨t, -, ht⟩ := hKc.elim_nhds_subcover U fun y _ ↦ (hUo y).mem_nhds (hUx y)
  have hstep (V G : Set X) (hV : IsOpen V) (hVn : V.Nonempty) (hG : IsOpen G) (hGd : Dense G) :
      ∃ V' : Set X, IsOpen V' ∧ V'.Nonempty ∧ V' ⊆ V ∧ closure V' ∩ K ⊆ V ∩ G := by
    obtain ⟨V', h1, h2, h3, h4⟩ := exists_step (t := t) (U := U) (fun y _ ↦ hUo y)
      (fun y _ ↦ hUr y) hV hVn hG hGd
    exact ⟨V', h1, h2, h3, fun z hz ↦ h4 ⟨hz.1, ht hz.2⟩⟩
  let S : Type u := {V : Set X // IsOpen V ∧ V.Nonempty}
  choose next hno hnn hns hnc using fun (n : ℕ) (V : S) ↦
    hstep V.val (f n) V.property.1 V.property.2 (hfo n) (hfd n)
  let V0 : S := ⟨interior K ∩ W, isOpen_interior.inter hWo,
    ⟨x, mem_interior_iff_mem_nhds.mpr hKx, hxW⟩⟩
  let seq : ℕ → S := fun n ↦ Nat.rec V0 (fun m V ↦ ⟨next m V, hno m V, hnn m V⟩) n
  have hseq (n : ℕ) : (seq (n + 1)).val = next n (seq n) := rfl
  have hsub (n : ℕ) : (seq (n + 1)).val ⊆ (seq n).val := by
    rw [hseq]; exact hns n (seq n)
  have hK (n : ℕ) : (seq n).val ⊆ K := by
    induction n with
    | zero => exact fun z hz ↦ interior_subset hz.1
    | succ n ih => exact (hsub n).trans ih
  have hanti : Antitone fun n ↦ (seq n).val := antitone_nat_of_succ_le hsub
  have hCs (n : ℕ) : closure (seq (n + 1)).val ∩ K ⊆ (seq n).val ∩ f n := by
    have := hnc n (seq n)
    rw [← hseq] at this
    exact this
  obtain ⟨y, hyK, hy⟩ := hKc.inter_iInter_nonempty (fun n ↦ closure (seq n).val)
    (fun n ↦ isClosed_closure) fun u ↦ by
      obtain ⟨N, hN⟩ := Finset.exists_nat_subset_range u
      obtain ⟨z, hz⟩ := (seq N).property.2
      refine ⟨z, hK N hz, mem_iInter₂.mpr fun i hi ↦ subset_closure ?_⟩
      have hi' : i < N := by simpa using hN hi
      exact hanti hi'.le hz
  rw [mem_iInter] at hy
  exact ⟨y, (hCs 0 ⟨hy 1, hyK⟩).1.2, mem_iInter.mpr fun n ↦ (hCs n ⟨hy (n + 1), hyK⟩).2⟩

/-- A locally pseudometrizable weakly locally compact space is a Baire space. -/
theorem baireSpace_of_locallyPseudoMetrizable [LocallyPseudoMetrizableSpace X]
    [WeaklyLocallyCompactSpace X] : BaireSpace X :=
  baireSpace_of_locallyRegularOn exists_locallyRegularOn

/-- Preimages of compact sets under the quotient to the Kolmogorov quotient are compact. -/
theorem isCompact_preimage_separationQuotient_mk {L : Set (SeparationQuotient X)}
    (hL : IsCompact L) : IsCompact (SeparationQuotient.mk ⁻¹' L : Set X) := by
  refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
  have hopen := (SeparationQuotient.isOpenQuotientMap_mk (X := X)).isOpenMap
  obtain ⟨t, ht⟩ := hL.elim_finite_subcover (fun i ↦ SeparationQuotient.mk '' U i)
    (fun i ↦ hopen _ (hU i)) fun z hz ↦ by
      obtain ⟨a, rfl⟩ := SeparationQuotient.surjective_mk z
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hz)
      exact mem_iUnion.mpr ⟨i, mem_image_of_mem _ hi⟩
  refine ⟨t, fun a ha ↦ ?_⟩
  obtain ⟨i, hi, hai⟩ := mem_iUnion₂.mp (ht (show SeparationQuotient.mk a ∈ L from ha))
  exact mem_iUnion₂.mpr ⟨i, hi, by
    rw [← SeparationQuotient.preimage_image_mk_open (hU i)]; exact hai⟩

/-- An `R₀` space which is a `k_{ω,1}`-space is hemicompact. -/
theorem hemicompact_of_kOmega [R0Space X] (h : KOmega false X) : Hemicompact X := by
  have h' : KOmega false (SeparationQuotient X) :=
    omega_quotient SeparationQuotient.isQuotientMap_mk h
  have : T1Space (SeparationQuotient X) := SeparationQuotient.t1Space_iff.mpr inferInstance
  obtain ⟨hQ⟩ := omega_hemi h'
  obtain ⟨L, hL, hc⟩ := hQ
  refine ⟨fun m ↦ SeparationQuotient.mk ⁻¹' L m, fun m ↦
    isCompact_preimage_separationQuotient_mk (hL m), fun A hA ↦ ?_⟩
  obtain ⟨m, hm⟩ := hc _ (hA.image SeparationQuotient.continuous_mk)
  exact ⟨m, fun a ha ↦ hm (mem_image_of_mem _ ha)⟩

/-- A `k_{ω,1}`-space which is locally pseudometrizable is a Baire space. -/
theorem baireSpace_of_kOmega (h : KOmega false X) [LocallyPseudoMetrizableSpace X] :
    BaireSpace X := by
  have : R0Space X := LocallyPseudoMetrizableSpace.r0
  have : FirstCountableTopology X := LocallyPseudoMetrizableSpace.firstCountable
  have := hemicompact_of_kOmega h
  have : WeaklyLocallyCompactSpace X := first_hemi
  exact baireSpace_of_locallyPseudoMetrizable

/-- A developable collectionwise normal space has a σ-locally finite base. -/
theorem sigmaLocallyFiniteBase_of_developable [CollectionwiseNormalSpace X]
    [h : Develop.Developable X] : SigmaLocallyFiniteBase X := by
  obtain ⟨V, ho, hf⟩ := h.out
  have : SigmaDiscreteBase X := sigmaDiscreteBase_of_development {
    cover := fun n ↦ range (V n)
    isOpen := fun n _ ⟨x, he⟩ ↦ he ▸ (ho n x).1
    sUnion_eq := fun n ↦ eq_univ_of_forall fun x ↦ mem_sUnion.mpr
      ⟨_, mem_range_self x, (ho n x).2⟩
    refines := by
      intro x U hu hx
      obtain ⟨n, hn⟩ := hf x U (hu.mem_nhds hx)
      exact ⟨n, forall_mem_range.mpr hn⟩ }
  infer_instance

end TopologyByExample.SatK
