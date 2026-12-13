/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.Solutions.TbeOp5579
public import TopologyByExample.OpenProblems.Solutions.TbeOp5580
public import TopologyByExample.OpenProblems.Solutions.TbeOp5581
import TopologyByExample.Theorems.PolishSpacesExclusionsV3
import TopologyByExample.Theorems.PolishSpacesSmallStrata

/-!
# The countable metric hedgehog as a Polish witness

The fixed-point obstruction for locally compact, locally connected, noncompact Polish spaces
rules out local compactness. This also rules out homogeneity, since the hedgehog is Baire and
σ-compact, and rules out a real-line embedding by local connectedness. Exchanging two spines
gives a nonidentity homeomorphism, as in the coordinate swap for complete Erdős space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.HedgehogSweep

open TopologyByExample.Spaces.CountableMetricHedgehog
open PolishSpaces FrontierMined

/-- A noncompact locally connected Polish space with the fixed-point property cannot be
locally compact. -/
theorem not_locallyCompact : ¬ LocallyCompactSpace Hedgehog := by
  intro h
  let := isCompletelyMetrizableSpace
  let := separable
  let := locallyConnected
  exact not_fixedPointProperty_of_locallyCompact_locallyConnected_noncompact not_compact fpp

/-- TBE-OP-5583. Each of the countably many spines is compact. -/
theorem op5583 : PartialMatchCountableMetricHedgehogHasSigmaCompact :=
  sigmaCompactSpace

/-- TBE-OP-5582. Homogeneity would imply local compactness by the Baire theorem. -/
theorem op5582 : ¬ PartialMatchCountableMetricHedgehogHasHomogeneous := by
  intro h
  let : HomogeneousSpace Hedgehog := h
  let := sigmaCompactSpace
  let := isCompletelyMetrizableSpace
  exact not_locallyCompact homogeneous_sigmaCompact_t2_baire_locallyCompact

/-- TBE-OP-5578. Bihomogeneity would imply homogeneity. -/
theorem op5578 : ¬ PartialMatchCountableMetricHedgehogHasBihomogeneous := by
  intro h
  let : BihomogeneousSpace Hedgehog := h
  exact op5582 bihomogeneous_homogeneous

/-- TBE-OP-5376. The hedgehog is locally connected and has a countable dispersion set. -/
theorem op5376 :
    PolishSpacesRowMUA3x021LocallyConnectedAndHasCountableDispersionSetAndNotHA047A4 :=
  ⟨Hedgehog, inferInstance, isCompletelyMetrizableSpace, TbeOp5581.proved, not_locallyCompact,
    locallyConnected, separable⟩

/-- TBE-OP-5387. The contraction also gives path connectedness. -/
theorem op5387 :
    PolishSpacesRowMUA3x034PathConnectedAndHasCountableDispersionSetAndNotLocHC7D2E9 := by
  let : ContractibleSpace Hedgehog := TbeOp5579.proved
  exact ⟨Hedgehog, inferInstance, isCompletelyMetrizableSpace, TbeOp5581.proved,
    not_locallyCompact, contractible_pathPreconnected, separable⟩

/-- TBE-OP-5437. The hedgehog is contractible, noncompact and has the fixed-point property. -/
theorem op5437 :
    PolishSpacesRowMUA3x085ContractibleAndFixedPointPropertyAndNotCompact :=
  ⟨Hedgehog, inferInstance, not_compact, isCompletelyMetrizableSpace, TbeOp5579.proved,
    fpp, separable⟩

private noncomputable def flipSpines (x : E) : E :=
  x + lp.single 1 0 (x 1 - x 0) + lp.single 1 1 (x 0 - x 1)

private theorem flipSpines_apply (x : E) (n : ℕ) :
    flipSpines x n = x (Equiv.swap 0 1 n) := by
  unfold flipSpines
  rw [lp.coeFn_add, lp.coeFn_add, Pi.add_apply, Pi.add_apply, lp.coeFn_single, lp.coeFn_single]
  rcases n with _ | _ | k
  · simp
  · simp
  · simp [Equiv.swap_apply_of_ne_of_ne (by omega : k + 2 ≠ 0) (by omega : k + 2 ≠ 1)]

private theorem not_rigid : ¬ RigidSpace Hedgehog := by
  intro hr
  have hc (n : ℕ) : Continuous (fun x : E ↦ x n) :=
    (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 1 n).continuous
  have hflip : Continuous flipSpines :=
    (continuous_id.add ((lp.isometry_single (p := 1) 0).continuous.comp
      ((hc 1).sub (hc 0)))).add
      ((lp.isometry_single (p := 1) 1).continuous.comp ((hc 0).sub (hc 1)))
  have hmem (x : Hedgehog) : flipSpines x.val ∈ carrier := by
    constructor
    · intro i
      rw [flipSpines_apply]
      exact x.property.1 _
    · intro i j hij
      rw [flipSpines_apply, flipSpines_apply]
      exact x.property.2 _ _ ((Equiv.swap 0 1).injective.ne hij)
  let f : Hedgehog → Hedgehog := fun x ↦ ⟨flipSpines x.val, hmem x⟩
  have hf : Continuous f := (hflip.comp continuous_subtypeVal).subtype_mk _
  have hi : Function.Involutive f := by
    intro x
    apply Subtype.ext
    apply lp.ext
    funext n
    change flipSpines (flipSpines x.val) n = x.val n
    rw [flipSpines_apply, flipSpines_apply, Equiv.swap_apply_self]
  let e : Hedgehog ≃ₜ Hedgehog := ⟨hi.toPerm f, hf, hf⟩
  let p : Hedgehog := ⟨lp.single 1 0 1, fun i ↦ by
    by_cases h : i = 0
    · subst i; simp
    · rw [lp.single_apply_ne 1 0 _ h]; exact ⟨le_rfl, zero_le_one⟩, fun i j hij ↦ by
    by_cases h : i = 0
    · exact Or.inr (lp.single_apply_ne _ _ _ (hij.symm.trans_eq h))
    · exact Or.inl (lp.single_apply_ne _ _ _ h)⟩
  have h := congrArg (fun g : Hedgehog ≃ₜ Hedgehog ↦ (g p).val 0) (RigidSpace.out e)
  change flipSpines p.val 0 = p.val 0 at h
  rw [flipSpines_apply] at h
  simp [p] at h

private theorem not_embeddable : ¬ EmbeddableInRealLine Hedgehog := by
  intro h
  let := locallyConnected
  exact not_locallyCompact locallyConnected_embeddableInRealLine_locallyCompact

/-- TBE-OP-5466. An order topology would give a real-line embedding. -/
theorem op5466 :
    PolishSpacesRowMUA5x115LocallyConnectedAndHasCountableDispersionSetAndConH784A5C := by
  let := separable
  let : FixedPointProperty Hedgehog := fpp
  let : PreconnectedSpace Hedgehog := fixedPointProperty_preconnected
  exact ⟨Hedgehog, inferInstance, isCompletelyMetrizableSpace, TbeOp5579.proved, TbeOp5581.proved,
    fun h ↦ not_embeddable (connected_linearlyOrderable_separable_embeddableInRealLine h),
    locallyConnected, not_rigid, separable⟩

/-- TBE-OP-5474. The hedgehog has dimension at most one but cannot embed in the line. -/
theorem op5474 :
    PolishSpacesRowMUA5x123LocallyConnectedAndContractibleAndNotRigidAndNotEmH59C79F :=
  ⟨Hedgehog, inferInstance, isCompletelyMetrizableSpace, TbeOp5579.proved, TbeOp5580.proved,
    not_embeddable, locallyConnected, not_rigid, separable⟩

end TopologyByExample.OpenProblems.Solutions.HedgehogSweep
