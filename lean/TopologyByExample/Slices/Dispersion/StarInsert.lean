/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.PetalApplications
public import TopologyByExample.Slices.Dispersion.ChainProfile
public import TopologyByExample.Slices.Dispersion.Fillings
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.TinyBundle007
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Separating the refinement signs with a countable dispersion set

Insert a countable metric star at zero in an interval. The noncompact fibre
prevents strong paracompactness. The projection, and the projections of the
star onto individual petals, reduce the dispersion argument to an interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.Pilot

private theorem interval_dispersion :
    ∃ D : Set I, D.Countable ∧ 0 ∉ D ∧ IsTotallyDisconnected Dᶜ := by
  obtain ⟨E, he, hd⟩ := exists_countable_dense I
  refine ⟨E \ {0}, he.mono sdiff_subset, fun h ↦ h.2 rfl, ?_⟩
  intro S hs hc x hx y hy
  have aux {u v : I} (hu : u ∈ S) (hv : v ∈ S) (hlt : u < v) : False := by
    obtain ⟨z, hz, hz'⟩ := hd.inter_open_nonempty _ isOpen_Ioo
      (show (Ioo u v).Nonempty from exists_between hlt)
    exact hs (hc.ordConnected.out hu hv ⟨hz.1.le, hz.2.le⟩)
      ⟨hz', ne_of_gt (lt_of_le_of_lt (unitInterval.nonneg u) hz.1)⟩
  exact le_antisymm (le_of_not_gt (aux hy hx)) (le_of_not_gt (aux hx hy))

open PilotPetals in
/-- A connected set off the cuts projects to a singleton on every spoke. -/
theorem metricStar_dispersion : HasCountableDispersionSet (Space (0 : I)) := by
  obtain ⟨D, hd, -, ht⟩ := interval_dispersion
  exact dispersion _ ⟨D, hd, ht⟩

open Replacement

private theorem replace_dispersion {P : I → Type} [∀ b, TopologicalSpace (P b)]
    [∀ b, Nonempty (P b)] (ho : ∀ b, b ≠ 0 → Subsingleton (P b))
    (hp : HasCountableDispersionSet (P 0)) : HasCountableDispersionSet (Replacement P) := by
  obtain ⟨D, hd, h₀, ht⟩ := interval_dispersion
  obtain ⟨E, he, ht'⟩ := hp.exists_set
  let s := fun b ↦ Classical.choice (inferInstance : Nonempty (P b))
  refine ⟨select s '' D ∪ mk 0 '' E, (hd.image _).union (he.image _), ?_⟩
  intro S hs hc
  have hsub : base '' S ⊆ Dᶜ := by
    rintro _ ⟨⟨b, y⟩, hy, rfl⟩ (hm : b ∈ D)
    have hn : b ≠ 0 := fun e ↦ h₀ (e ▸ hm)
    exact hs hy (Or.inl ⟨b, hm, congrArg (mk b) ((ho b hn).elim _ _)⟩)
  have heq {u v} (hu : u ∈ S) (hv : v ∈ S) : base u = base v :=
    ht _ hsub (hc.image _ continuous_base.continuousOn)
      (mem_image_of_mem _ hu) (mem_image_of_mem _ hv)
  rintro ⟨b, x⟩ hx ⟨c, y⟩ hy
  have h : b = c := heq hx hy
  subst c
  by_cases h : b = 0
  · subst b
    have hi := closedEmbedding_mk (F := P) 0
    have hcov : S ⊆ range (mk 0) := by
      rw [range_mk]
      exact fun z hz ↦ heq hz hx
    exact congrArg (mk 0) (ht' _ (fun z hz hm ↦ hs hz (Or.inr (mem_image_of_mem _ hm)))
      (hc.preimage_of_isClosedMap hi.injective hi.isClosedMap hcov) hx hy)
  exact congrArg (mk b) ((ho b h).elim _ _)

open CWComplexes LocalHomotopy PolishSpaces

/-- A bridge factor with only strong paracompactness negative. -/
def Tight (X : Type) [TopologicalSpace X] : Prop :=
  Part X True True True True True True True False True True True True True ∧
    LocallyArcConnectedSpace X ∧ ArcConnectedSpace X

private theorem tightFamily {P : I → Type} [∀ b, TopologicalSpace (P b)]
    [∀ b, Nonempty (P b)] [∀ b, ContractibleSpace (P b)] [∀ b, T1Space (P b)]
    (ho : ∀ b, b ≠ 0 → Subsingleton (P b))
    (v : Fibre (P 0) True True True False True True True)
    (hp : HasCountableDispersionSet (P 0)) : Tight (Replacement P) := by
  have := unitInterval_contractible
  have := unitInterval_embeddableInRealLine
  have := locallyInjectivelyPathConnectedSpace_unitInterval
  have := injectivelyPathConnectedSpace_unitInterval
  have := (Replacement.homotopyEquiv P).contractibleSpace
  have hfix (b : I) : FixedPointProperty (P b) := by
    by_cases e : b = 0
    · subst b
      exact v.fixed trivial
    exact ⟨fun _ _ ↦ ⟨Classical.ofNonempty, (ho b e).elim _ _⟩⟩
  have hn : ¬IsOpen ({0} : Set I) := by
    intro h
    have e := (isClopen_iff.mp ⟨isClosed_singleton, h⟩).resolve_left
      (singleton_nonempty (0 : I)).ne_empty
    exact one_ne_zero (α := I) (e.symm.subset (mem_univ 1))
  have hw : WeightAtMostContinuum I :=
    ⟨_, isBasis_countableBasis _, (Cardinal.le_aleph0_iff_set_countable.mpr
      (countable_countableBasis _)).trans Cardinal.aleph0_le_continuum⟩
  refine ⟨?_, (local_arc_insert_iff 0 ho).mpr ⟨inferInstance, v.localArcs.mpr trivial⟩,
    (arc_insert_iff 0 ho).mpr ⟨inferInstance, v.arcs.mpr trivial⟩⟩
  exact ⟨inferInstance, ⟨mk 0 Classical.ofNonempty, isClosed_singleton⟩,
    iff_true_intro ((Replacement.alpha_iff 0 ho).mpr
      ⟨alphaOne_of_firstCountable, v.alpha.mpr trivial⟩),
    iff_true_intro (baire_iff.mpr inferInstance),
    iff_true_intro ((countableDimensional_iff 0 ho).mpr
      ⟨embeddableInRealLine_countableDimensional, v.dimension.mpr trivial⟩),
    iff_true_intro (pi_iff.mpr CountablePiWeight.of_second),
    iff_true_intro (by have := contractible_acyclic (X := Replacement P)
                       exact acyclic_finitelyGeneratedHomology),
    iff_true_intro (replace_dispersion ho hp),
    iff_true_intro (semi_of_weak weak_of_contractible),
    iff_false_intro (not_strong 0 hn v.compact.mp),
    iff_true_intro ((subpara_iff 0 (IsGδ.singleton _) ho).mpr
      ⟨PilotBridge.interval_subpara, v.cover.mpr trivial⟩),
    iff_true_intro (by have := contractible_simplyConnected (X := Replacement P)
                       exact simplyConnected_torsionFreeFundamentalGroup),
    iff_true_intro (by have := contractible_acyclic (X := Replacement P)
                       exact acyclic_trivialFirstHomology),
    iff_true_intro ((Replacement.weight_iff 0 ho).mpr ⟨hw, v.weight.mpr trivial⟩),
    iff_true_intro ((fixedPoint_iff hfix).mpr unitInterval_fixedPointProperty)⟩

/-- Insert the star over the left endpoint. -/
theorem tightStar : ∃ (X : Type) (_ : TopologicalSpace X), Tight X := by
  classical
  let Y := PilotPetals.Space (0 : I)
  let P (b : I) : TopCat.{0} := if b = 0 then TopCat.of Y else TopCat.of Unit
  have h₁ : P 0 = TopCat.of Y := ite_eq_left rfl
  have h₂ (b : I) (h : b ≠ 0) : P b = TopCat.of Unit := ite_eq_right h
  have : ∀ b, T1Space (P b) := by
    intro b
    by_cases e : b = 0
    · rw [e, h₁]
      exact inferInstanceAs (T1Space Y)
    · rw [h₂ b e]
      exact inferInstanceAs (T1Space Unit)
  have : ∀ b, ContractibleSpace (P b) := by
    intro b
    by_cases e : b = 0
    · rw [e, h₁]
      exact PilotPetals.interval_contractible
    · rw [h₂ b e]
      exact inferInstanceAs (ContractibleSpace Unit)
  refine ⟨Replacement (fun b ↦ P b), inferInstance, tightFamily ?_ ?_ ?_⟩
  · intro b h
    rw [h₂ b h]
    exact inferInstanceAs (Subsingleton Unit)
  · rw [h₁]
    exact PilotPetals.starFibre
  · rw [h₁]
    exact metricStar_dispersion

end TopologyByExample.Pilot
