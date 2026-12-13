/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Spaces.RigidCompactCombAttachment
public import TopologyByExample.Theorems.CWComplexExclusions

/-!
# Dimension and dispersion facts for the rigid compact comb attachment

The rigid compact comb attachment is the rigid dendrite attachment over `K = C × [0, 1]`, where
`C` is the comb space. We show:

* `C × [0, 1]` is finite-dimensional: `C` is a closed subset of the plane, which has finite
  covering dimension, and the product of two compact finite-dimensional spaces is
  finite-dimensional. Hence the attachment is finite-dimensional, and therefore
  countable-dimensional and weakly infinite-dimensional.
* `C × [0, 1]` has no countable dispersion set: the base segment of the comb times `[0, 1]` is a
  square, which contains a continuous injective image of the plane, and the plane has no
  countable dispersion set. Hence the attachment has none either.

A continuous injection carries countable dispersion sets backwards
(`hasCountableDispersionSet_of_injective`). Short arguments; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.Sweep29CComb

open TopologyByExample Set Topology TopologicalSpace
open scoped unitInterval

/-- If `Y` admits a continuous injection into a space with a countable dispersion set, then `Y`
has a countable dispersion set (pull the set back). -/
theorem hasCountableDispersionSet_of_injective {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : Y → X} (hf : Continuous f) (hinj : Function.Injective f)
    [h : HasCountableDispersionSet X] : HasCountableDispersionSet Y := by
  obtain ⟨D, hDc, hDtd⟩ := h.exists_set
  refine ⟨f ⁻¹' D, hDc.preimage hinj, fun s hs hsc a ha b hb ↦ ?_⟩
  have himg : f '' s ⊆ Dᶜ := by rintro _ ⟨x, hx, rfl⟩; exact hs hx
  exact hinj (hDtd _ himg (hsc.image _ hf.continuousOn) ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)

/-- A continuous injection of the real line into the unit interval, `x ↦ (arctan x + π/2) / π`. -/
noncomputable def squash (x : ℝ) : I :=
  ⟨(Real.arctan x + Real.pi / 2) / Real.pi, by
    have h1 := Real.neg_pi_div_two_lt_arctan x
    have h2 := Real.arctan_lt_pi_div_two x
    have hp := Real.pi_pos
    constructor
    · apply div_nonneg <;> linarith
    · rw [div_le_one hp]; linarith⟩

/-- `squash` is continuous. -/
theorem continuous_squash : Continuous squash :=
  Continuous.subtype_mk (by fun_prop) _

/-- `squash` is injective. -/
theorem squash_injective : Function.Injective squash := by
  intro x y h
  have h' := congrArg Subtype.val h
  simp only [squash] at h'
  have hp := Real.pi_pos
  rw [div_left_inj₀ hp.ne'] at h'
  exact Real.arctan_injective (by linarith)

/-- The comb space is finite-dimensional. -/
theorem finiteDimensionalSpace_combSpace : FiniteDimensionalSpace CombSpace := by
  have := PolishSpaces.plane_finiteDimensional
  exact PolishSpaces.finiteDimensionalSpace_of_isClosedEmbedding
    (f := (Subtype.val : CombSpace → ℝ × ℝ)) CombSpace.isClosed_comb.isClosedEmbedding_subtypeVal

/-- The product of the comb space with the unit interval is finite-dimensional. -/
theorem finiteDimensionalSpace_combSpace_prod : FiniteDimensionalSpace (CombSpace × I) := by
  obtain ⟨n, hn⟩ := finiteDimensionalSpace_combSpace.out
  exact ⟨_, CWComplexes.coveringDimLe_prod_compact hn PolishSpaces.unitInterval_dimAtMostOne.out⟩

/-- The rigid compact comb attachment is finite-dimensional. -/
theorem finiteDimensionalSpace :
    FiniteDimensionalSpace Spaces.RigidCompactCombAttachment.Space := by
  have := finiteDimensionalSpace_combSpace_prod
  exact RigidAttachment.finiteDimensionalSpace

/-- The rigid compact comb attachment is countable-dimensional. -/
theorem countableDimensionalSpace :
    CountableDimensionalSpace Spaces.RigidCompactCombAttachment.Space := by
  have := finiteDimensionalSpace
  have : SecondCountableTopology Spaces.RigidCompactCombAttachment.Space :=
    RigidAttachment.secondCountableTopology
  have : MetrizableSpace Spaces.RigidCompactCombAttachment.Space := RigidAttachment.metrizableSpace
  exact PolishSpaces.finiteDimensional_secondCountable_regular_countableDimensional

/-- The rigid compact comb attachment is weakly infinite-dimensional. -/
theorem weaklyInfiniteDimensionalSpace :
    WeaklyInfiniteDimensionalSpace Spaces.RigidCompactCombAttachment.Space := by
  have := countableDimensionalSpace
  have : SecondCountableTopology Spaces.RigidCompactCombAttachment.Space :=
    RigidAttachment.secondCountableTopology
  have : MetrizableSpace Spaces.RigidCompactCombAttachment.Space := RigidAttachment.metrizableSpace
  let _ := metrizableSpaceMetric Spaces.RigidCompactCombAttachment.Space
  exact PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- The product of the comb space with the unit interval has no countable dispersion set: it
contains a continuous injective image of the plane (inside the base segment times `[0, 1]`). -/
theorem not_hasCountableDispersionSet_combSpace_prod :
    ¬HasCountableDispersionSet (CombSpace × I) := by
  intro h
  let g : ℝ × ℝ → CombSpace × I := fun p ↦
    (⟨((squash p.1 : ℝ), 0), Or.inl ⟨(squash p.1).property, rfl⟩⟩, squash p.2)
  have hg : Continuous g := by
    refine Continuous.prodMk (Continuous.subtype_mk ?_ _) (continuous_squash.comp continuous_snd)
    exact (continuous_subtypeVal.comp (continuous_squash.comp continuous_fst)).prodMk
      continuous_const
  have hinj : Function.Injective g := by
    intro p q hpq
    have h1 := congrArg (fun z ↦ (z.1 : ℝ × ℝ).1) hpq
    have h2 := congrArg Prod.snd hpq
    exact Prod.ext (squash_injective (Subtype.ext h1)) (squash_injective h2)
  exact PolishSpaces.plane_not_hasCountableDispersionSet
    (hasCountableDispersionSet_of_injective hg hinj)

/-- The rigid compact comb attachment has no countable dispersion set. -/
theorem not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet Spaces.RigidCompactCombAttachment.Space :=
  RigidAttachment.not_hasCountableDispersionSet not_hasCountableDispersionSet_combSpace_prod

end TopologyByExample.OpenProblems.Solutions.Sweep29CComb
