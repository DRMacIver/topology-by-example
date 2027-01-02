/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCp.Clopens
public import TopologyByExample.Theorems.AlphaCp.Dimension
public import TopologyByExample.Theorems.AlphaCp.Images
public import TopologyByExample.Theorems.AlphaBranch.Single
public import TopologyByExample.Theorems.TsabanSelection.BorelImages
import all TopologyByExample.Theorems.TinyBundle002

/-!
# Covers testing quasinormal convergence

For wQN, clopen γ-covers suffice once strong zero-dimensionality
is known. For QN on a perfectly normal space, the corresponding
selection principle is Borel Hurewicz. We can also use single
selection for γ-covers by zero sets on an arbitrary domain.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology
open scoped MeasureTheory

namespace TopologyByExample.SelectionPrinciples

open Alpha Alpha.Orthogonal PointwiseFunctionSpace ZeroSets CoverKind

variable {X : Type*} [TopologicalSpace X]

/-- Clopen γ-selection reads off the lower tier for Boolean functions. -/
theorem clopen_gamma_iff_bool :
    SOne {𝒰 ∈ gammaCovers X | ∀ U ∈ 𝒰, IsClopen U} (gammaCovers X) ↔
      Space .two (PointwiseFunctionSpace X Bool) := by
  rw [← four_clopen_iff, four_iff_single
    (fun _ h n ↦ (finite_Iic n).isClopen_biUnion fun i _ ↦ h i)]
  have he : gammaTests (fun U : Set X ↦ IsClopen U) =
      {𝒰 ∈ gammaCovers X | ∀ U ∈ 𝒰, IsClopen U} := by
    ext 𝒰
    refine ⟨fun h ↦ ?_, fun h ↦ ⟨h.1.2, fun U hu ↦ (h.2 U hu).compl⟩⟩
    have hc (U) (hu : U ∈ 𝒰) : IsClopen U := isClopen_compl_iff.mp (h.2 U hu)
    exact ⟨⟨⟨h.1.toIsCover, fun U hu ↦ (hc U hu).isOpen⟩, h.1⟩, hc⟩
  rw [he]
  refine ⟨fun h 𝒰 hu ↦ ?_, fun h 𝒰 hu ↦ ?_⟩
  · obtain ⟨U, hU, hg⟩ := h 𝒰 hu
    refine ⟨U, hU, hg, ?_⟩
    rintro _ ⟨n, rfl⟩
    exact (hu n).2 _ (hU n)
  obtain ⟨U, hU, hg⟩ := h 𝒰 hu
  exact ⟨U, hU, hg.1⟩

/-- An intrinsic, separation-free description of wQN. -/
theorem wqn_iff_clopen_gamma :
    wQN X ↔ StronglyZeroDimensionalSpace X ∧
      SOne {𝒰 ∈ gammaCovers X | ∀ U ∈ 𝒰, IsClopen U} (gammaCovers X) := by
  rw [wqn_iff_bool, clopen_gamma_iff_bool]

/-- With strong zero-dimensionality, open γ-selection implies wQN. -/
theorem wqn_of_single [StronglyZeroDimensionalSpace X]
    (h : SOne (gammaCovers X) (gammaCovers X)) : wQN X :=
  wqn_iff_clopen_gamma.mpr ⟨inferInstance, h.mono (fun _ h ↦ h.1) Subset.rfl⟩

omit [TopologicalSpace X] in
/-- Restricting the permitted members of a γ-cover preserves single
selection, since the chosen members obey the same restriction. -/
theorem restrict_gamma_tests {P Q : Set X → Prop} (h : SOne (gammaTests Q) (gammaTests Q))
    (hle : ∀ U, P U → Q U) : SOne (gammaTests P) (gammaTests P) := by
  intro 𝒰 hu
  obtain ⟨U, hm, hg⟩ := h 𝒰 fun i ↦ ⟨(hu i).1, fun V hv ↦ hle _ ((hu i).2 _ hv)⟩
  refine ⟨U, hm, hg.1, ?_⟩
  rintro _ ⟨i, rfl⟩
  exact (hu i).2 _ (hm i)

/-- Allow γ-covers by zero sets and optionally any other Baire
sets. The resulting single-selection principles are all equivalent
to quasinormality, even if the permitted classes lack closure properties. -/
theorem qn_iff_gamma_tests {P : Set X → Prop}
    (hl : ∀ U, IsCozero U → P U) (hu : ∀ U, P U → MeasurableSet[baireSigma X] U) :
    QN X ↔ SOne (gammaTests P) (gammaTests P) := by
  refine ⟨fun h ↦ ?_, fun h ↦ (onFamilies_iff_qn .two hl hu).mp (two_of_single h)⟩
  let := baireSigma X
  apply restrict_gamma_tests (Q := fun U ↦ MeasurableSet U) _ hu
  apply (four_iff_single (fun _ h _ ↦ MeasurableSet.biUnion (to_countable _)
    fun i _ ↦ h i)).mp
  exact (onFamilies_iff_qn .four (fun _ h ↦ baireSigma.cozero h) (fun _ h ↦ h)).mpr h

/-- On perfectly normal spaces QN is precisely the Borel version of
the Hurewicz property. -/
theorem qn_iff_borel_hurewicz {X : Type} [TopologicalSpace X] [PerfectlyNormalSpace X] :
    QN X ↔ UFinite (borelCovers X) (borelGammaCovers X) :=
  qn_iff_borel_bounded.trans uFinite_borel_gamma_iff_bounded.symm

end TopologyByExample.SelectionPrinciples
