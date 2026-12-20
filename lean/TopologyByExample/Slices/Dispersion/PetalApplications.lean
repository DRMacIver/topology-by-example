/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.PetalsFacts
public import TopologyByExample.Slices.Dispersion.PetalsLoops
public import TopologyByExample.Slices.Dispersion.FiveSuspension
public import TopologyByExample.Slices.Dispersion.FiveObstruction
public import TopologyByExample.Slices.Dispersion.Insert
import TopologyByExample.Slices.Dispersion.Prism
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.SingularHomologyHurewicz
import TopologyByExample.Theorems.TinyBundle007
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Two applications of the countable bouquet

Suspended projective-plane prisms give independent torsion classes while
retaining simple connectedness and semilocal contractibility. With unit
intervals as petals we obtain a contractible noncompact replacement fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.PilotPetals

open CWComplexes PilotPolyhedra PolishSpaces WedgeAt

variable {X : Type} [TopologicalSpace X]

/-- Projection onto one petal separates its torsion class from those on
every other petal. -/
theorem not_finitelyGeneratedHomology (o : X) (ht : ¬TorsionFreeHomologySpace X) :
    ¬FinitelyGeneratedHomologySpace (Space o) :=
  not_finitelyGeneratedHomology_of_retracts ht
    (fun i ↦ ⟨petal o i, continuous_petal o i⟩)
    (fun i ↦ ⟨proj i, continuous_proj i⟩)
    (fun i ↦ proj_petal i) (fun _ _ h ↦ ⟨o, proj_petal_ne h⟩)

private theorem prism_bouquet (P : PrismData X true true) [SimplyConnectedSpace X]
    (ht : ¬TorsionFreeHomologySpace X) :
    Pilot.Ground (root P.root) True True True True False True True True True True True True
      True True := by
  have := P.compact
  have := P.metrizable
  let _ := metrizableSpaceMetric X
  have : Nontrivial X := by
    by_contra hn
    have : Subsingleton X := not_nontrivial_iff_subsingleton.mp hn
    exact ht subsingleton_torsionFreeHomology
  have := simplyConnected P.pointed_root
  obtain ⟨-, -, -, hz, -, -, -, hm, _⟩ := P.summand
  refine ⟨?_, inferInstance, isGδ_root _, punctured P.punctured,
    iff_true_intro (locallyArcConnectedSpace _ P.locallyArcConnectedSpace),
    iff_true_intro (arcConnectedSpace _)⟩
  exact ⟨inferInstance, ⟨root P.root, isClosed_singleton⟩,
    iff_true_intro (alphaOne _), iff_true_intro (baireSpace _),
    iff_true_intro (countableDimensionalSpace _ hz), iff_true_intro (countablePiWeight _),
    iff_false_intro (not_finitelyGeneratedHomology _ ht),
    iff_false_intro (Pilot.no_dispersion_of_embedding (embedding_petal _ 0) P.not_dispersion),
    iff_true_intro (semiContractible hm P.pointed_root), iff_true_intro (stronglyParacompact _),
    iff_true_intro (subparacompact _), iff_true_intro simplyConnected_torsionFreeFundamentalGroup,
    iff_true_intro simplyConnected_trivialFirstHomology, iff_true_intro (weightAtMostContinuum _),
    iff_true_intro (fixedPointProperty _ P.fixedPointProperty)⟩

/-- A marked bouquet of suspended prisms fails finite generation of homology. -/
theorem ready :
    Pilot.Ready True True True True False True True True True True True True True True := by
  have := suspended_simply
  exact ⟨Space suspended.root, inferInstance, root suspended.root,
    prism_bouquet suspended suspended_torsion, pointed_root suspended.pointed_root⟩

/-- Enlarging a uniform neighbourhood by one punctured petal at a time
gives a cover with no finite subcover. -/
theorem not_compact [T1Space X] [Nontrivial X] (o : X) : ¬CompactSpace (Space o) := by
  intro h
  obtain ⟨x, hx⟩ := exists_ne o
  let U (i : ℕ) : Set (Space o) := coord ⁻¹' {x}ᶜ ∪ proj i ⁻¹' {o}ᶜ
  have hu (i : ℕ) : IsOpen (U i) :=
    (isOpen_compl_singleton.preimage continuous_coord).union
      (isOpen_compl_singleton.preimage (continuous_proj i))
  have hc : univ ⊆ ⋃ i, U i := by
    intro z _
    obtain ⟨i, y, rfl⟩ := cover z
    refine mem_iUnion.mpr ⟨i, ?_⟩
    rcases eq_or_ne y x with rfl | hn
    · exact Or.inr (show proj i (petal o i y) ≠ o by rwa [proj_petal])
    · exact Or.inl hn
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover U hu hc
  obtain ⟨j, hj⟩ := Infinite.exists_notMem_finset s
  obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp (hs (mem_univ (petal o j x)))
  have hn : i ≠ j := fun e ↦ hj (e ▸ hi)
  exact hi'.elim (fun e ↦ e rfl) (fun e ↦ e (proj_petal_ne hn x))

private theorem interval_contraction :
    Nonempty (PointedContraction (⟨0, mem_univ (0 : I)⟩ : (univ : Set I))) := by
  let f (p : I × (univ : Set I)) : (univ : Set I) :=
    ⟨Icc.convexComb 0 p.2.val p.1, mem_univ _⟩
  have hf : Continuous f := (Icc.continuous_convexComb_prod.comp
    (continuous_const.prodMk ((continuous_subtypeVal.comp continuous_snd).prodMk
      continuous_fst))).subtype_mk _
  exact ⟨⟨⟨f, hf⟩, fun _ ↦ Subtype.ext (Icc.convexComb_zero _ _),
    fun _ ↦ Subtype.ext (Icc.convexComb_one _ _), fun _ ↦ Subtype.ext (Icc.convexComb_eq _ _)⟩⟩

/-- Straight contraction of the interval contracts all petals at once. -/
theorem interval_contractible : ContractibleSpace (Space (0 : I)) := by
  obtain ⟨H⟩ := interval_contraction
  obtain ⟨G⟩ := pointed_tube (mem_univ (0 : I)) H
  have h := contractible_pointed G
  rw [tube, preimage_univ] at h
  exact (Homeomorph.Set.univ _).contractibleSpace_iff.mp h

/-- Unit intervals based at zero form a noncompact replacement fibre. -/
theorem starFibre : Pilot.Fibre (Space (0 : I)) True True True False True True True := by
  have := locallyInjectivelyPathConnectedSpace_unitInterval
  have := unitInterval_embeddableInRealLine
  have := unitInterval_contractible
  exact ⟨inferInstance, inferInstance,
    ⟨root 0, isGδ_root _⟩, interval_contractible,
    fun _ ↦ fixedPointProperty _ unitInterval_fixedPointProperty, iff_true_intro (alphaOne _),
    iff_true_intro (countableDimensionalSpace _ embeddableInRealLine_countableDimensional),
    iff_true_intro (locallyArcConnectedSpace _ inferInstance), iff_false_intro (not_compact _),
    iff_true_intro (subparacompact _), iff_true_intro (weightAtMostContinuum _),
    iff_true_intro (arcConnectedSpace _)⟩

/-- Availability of the noncompact fibre for the marked constructions. -/
theorem filling : Pilot.Filling True True True False True True True :=
  ⟨_, _, starFibre⟩

assert_standard_axioms ready
assert_standard_axioms filling

end TopologyByExample.PilotPetals
