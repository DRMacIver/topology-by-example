/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.UniversalDomains
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.CompactTest
public import Mathlib.Topology.Compactness.SigmaCompact

/-!
# Localizing the compact Hausdorff tests

Intersecting a set passing all compact Hausdorff tests in a Polish target
with a σ-compact subset yields a set passing all topological tests.
For Baire space the σ-compact sets of interest are the cones below a
fixed eventual upper bound. The converse holds for this family because
each compact image has a coordinatewise bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CondensedTopology

variable {X : Type} [TopologicalSpace X] [PolishSpace X] {A : Set X}

/-- After restriction to a compact subset of a Polish target, compact Hausdorff
tests suffice for universal Baireness. The test domain can be arbitrary. -/
theorem IsCompactHausdorffUniversallyBaire.inter_compact
    (ha : IsCompactHausdorffUniversallyBaire A) {K : Set X} (hk : IsCompact K) :
    IsTopologicallyUniversallyBaire (A ∩ K) := by
  rw [topologicallyUniversallyBaire_iff_pullbacks]
  intro g hg
  rw [topologicallyUniversallyBaire_iff_discrete]
  intro ι _ _ f hf
  let p := g ∘ f
  have hp : Continuous p := hg.comp hf
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have hK : IsCompactHausdorffUniversallyBaire ((Subtype.val : K → X) ⁻¹' A) :=
    fun Z _ _ _ u hu ↦ ha Z _ (continuous_subtypeVal.comp hu)
  have hb : BaireMeasurableSet (p ⁻¹' K) :=
    .of_compl (hk.isClosed.preimage hp).isOpen_compl.baireMeasurableSet
  change BaireMeasurableSet (p ⁻¹' (A ∩ K))
  rw [preimage_inter]
  exact baireMeasurableSet_of_trace hb <|
    hK.bairePreimagesFrom (p ⁻¹' K) (fun y ↦ ⟨p y, y.property⟩)
      ((hp.comp continuous_subtypeVal).subtype_mk _)

/-- Compact Hausdorff tests give universal Baireness on every σ-compact piece. -/
theorem IsCompactHausdorffUniversallyBaire.inter_sigmaCompact
    (ha : IsCompactHausdorffUniversallyBaire A) {K : Set X} (hk : IsSigmaCompact K) :
    IsTopologicallyUniversallyBaire (A ∩ K) := by
  obtain ⟨L, hL, rfl⟩ := hk
  intro Y _ f hf
  rw [inter_iUnion, preimage_iUnion]
  exact .iUnion fun n ↦ ha.inter_compact (hL n) Y f hf

/-- For σ-compact Polish targets, passing all compact Hausdorff tests already
implies passing all topological tests. -/
theorem IsCompactHausdorffUniversallyBaire.of_sigmaCompactSpace [SigmaCompactSpace X]
    (ha : IsCompactHausdorffUniversallyBaire A) : IsTopologicallyUniversallyBaire A := by
  simpa only [inter_univ] using ha.inter_sigmaCompact isSigmaCompact_univ

/-- A cone below a fixed eventual bound is a countable union of compact boxes. -/
theorem isSigmaCompact_eventuallyLE (b : ℕ → ℕ) :
    IsSigmaCompact {x : ℕ → ℕ | x ≤ᶠ[atTop] b} := by
  let B (N k i : ℕ) := if i < N then k else b i
  have he : {x : ℕ → ℕ | x ≤ᶠ[atTop] b} = ⋃ N : ℕ, ⋃ k : ℕ, Iic (B N k) := by
    ext x
    rw [mem_ofPred_eq, mem_iUnion]
    constructor
    · intro hx
      obtain ⟨N, hN⟩ := eventually_atTop.mp hx
      obtain ⟨k, hk⟩ := ((finite_Iio N).image x).bddAbove
      refine ⟨N, mem_iUnion.mpr ⟨k, mem_Iic.mpr fun i ↦ ?_⟩⟩
      unfold B
      split
      · exact hk (mem_image_of_mem x ‹i < N›)
      · exact hN i (le_of_not_gt ‹¬ i < N›)
    rintro ⟨N, h⟩
    obtain ⟨k, hk⟩ := mem_iUnion.mp h
    exact eventually_atTop.mpr ⟨N, fun i hi ↦
      (mem_Iic.mp hk i).trans_eq (ite_eq_right hi.not_gt)⟩
  rw [he]
  exact isSigmaCompact_iUnion _ fun N ↦ isSigmaCompact_iUnion_of_isCompact _ fun k ↦
    isCompact_pi_infinite fun i ↦ (finite_Iic (B N k i)).isCompact

/-- In Baire space, compact Hausdorff tests are equivalent to universal
Baireness after each eventual bound is imposed. -/
theorem compactHausdorffUniversallyBaire_iff_eventuallyLE {B : Set (ℕ → ℕ)} :
    IsCompactHausdorffUniversallyBaire B ↔
      ∀ b : ℕ → ℕ, IsTopologicallyUniversallyBaire (B ∩ {x | x ≤ᶠ[atTop] b}) := by
  refine ⟨fun h b ↦ h.inter_sigmaCompact (isSigmaCompact_eventuallyLE b), ?_⟩
  intro h Y _ _ _ f hf
  have hb (i : ℕ) : ∃ k, ∀ y, f y i ≤ k := by
    obtain ⟨k, hk⟩ := (isCompact_range ((continuous_apply i).comp hf)).finite_of_discrete.bddAbove
    exact ⟨k, fun y ↦ hk (mem_range_self y)⟩
  choose b hb using hb
  have he : f ⁻¹' (B ∩ {x | x ≤ᶠ[atTop] b}) = f ⁻¹' B := by
    ext y
    exact and_iff_left (show f y ≤ᶠ[atTop] b from Eventually.of_forall fun i ↦ hb i y)
  exact he ▸ h b Y f hf

/-- Question 14.2 reduces to a failure of passage from eventual bounds to
unbounded outputs for tests on countable powers of discrete spaces. -/
theorem not_compactHausdorffBaireNotTopologicalBaire_iff :
    ¬ CompactHausdorffBaireNotTopologicalBaire ↔
      ∀ B : Set (ℕ → ℕ),
        (∀ b : ℕ → ℕ, IsTopologicallyUniversallyBaire (B ∩ {x | x ≤ᶠ[atTop] b})) →
        ∀ (ι : Type) [TopologicalSpace ι] [DiscreteTopology ι], BairePreimagesFrom (ℕ → ι) B := by
  rw [compactHausdorffBaireNotTopologicalBaire_iff_nat]
  simp only [not_exists, not_and, not_not, ← compactHausdorffUniversallyBaire_iff_eventuallyLE,
    ← topologicallyUniversallyBaire_iff_discrete]

end TopologyByExample.OpenProblems.CondensedTopology
