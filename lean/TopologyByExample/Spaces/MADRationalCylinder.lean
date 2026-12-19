/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
public import Mathlib.Topology.Instances.RatLemmas
import Mathlib.Topology.Separation.GDelta
public import TopologyByExample.Spaces.NoetherianMAD
public import TopologyByExample.Theorems.K2Sequential
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# The compact coherentification of a rational cylinder

The horizontal slice recovers a nonsequential compact countable T₁ space as a
retract, ruling out compact generation. Rational slices prevent any compact set
from having interior.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology CompactCoherentification

namespace TopologyByExample.MADRationalCylinder

/-- The compact coherentification of the product of the Noetherian space of
a maximal almost disjoint family with the rational line. -/
def Space := CompactCoherentification (NoetherianMAD.Space × ℚ)

noncomputable instance : TopologicalSpace Space :=
  inferInstanceAs (TopologicalSpace (CompactCoherentification (NoetherianMAD.Space × ℚ)))

/-- The cylinder is inhabited. -/
theorem nonempty : Nonempty Space :=
  ⟨CompactCoherentification.mk _ (NoetherianMAD.point, (0 : ℚ))⟩

/-- Closed sets in the cylinder are detected by compact subspaces. -/
theorem coherent : CompactlyCoherentSpace Space :=
  inferInstanceAs (CompactlyCoherentSpace (CompactCoherentification (NoetherianMAD.Space × ℚ)))

private theorem continuous_slice {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactlyCoherentSpace X] {f : X → Y} (hf : Continuous f) :
    Continuous (CompactCoherentification.mk Y ∘ f) :=
  CompactCoherentification.map_comp_mk ▸ (continuous_map_of_continuous hf).comp continuous_mk

/-- Projection to the first factor has a continuous section, so compact
generation would imply compact generation of the first factor. -/
theorem not_generated : ¬CompactlyGeneratedSpace Space := by
  intro h
  let p : Space → NoetherianMAD.Space :=
    Prod.fst ∘ (CompactCoherentification.mk (NoetherianMAD.Space × ℚ)).symm
  have hp : Continuous p := continuous_dom_of_continuous continuous_fst
  have hq := continuous_slice (continuous_id.prodMk
    (continuous_const (X := NoetherianMAD.Space) (y := (0 : ℚ))))
  have : CompactlyGeneratedSpace NoetherianMAD.Space := by
    refine compactlyGeneratedSpace_of_isClosed fun A ha ↦ ?_
    have hb : IsClosed (p ⁻¹' A) :=
      CompactlyGeneratedSpace.isClosed' fun K _ _ _ f hf ↦ ha K (p ∘ f) (hp.comp hf)
    convert hb.preimage hq using 1
    ext y
    let e := CompactCoherentification.mk (NoetherianMAD.Space × ℚ)
    change y ∈ A ↔ (e.symm (e (y, 0))).1 ∈ A
    rw [e.symm_apply_apply]
  refine NoetherianMAD.not_sequentialSpace
    (sequential_of_compactlyGenerated_gdeltaPoints fun x ↦ ?_)
  simpa only [compl_compl] using ({x}ᶜ : Set NoetherianMAD.Space).to_countable.isGδ_compl

/-- A compact neighbourhood would project onto a compact neighbourhood in the
rationals, by continuity of the rational slice through its centre. -/
theorem nowhere : NowhereLocallyCompactSpace Space := by
  constructor
  intro K hK
  let e := CompactCoherentification.mk (NoetherianMAD.Space × ℚ)
  let p : Space → ℚ := Prod.snd ∘ e.symm
  have hp : Continuous p := continuous_dom_of_continuous continuous_snd
  refine eq_empty_of_forall_notMem fun z hz ↦ ?_
  let f : ℚ → Space := fun q ↦ e ((e.symm z).1, q)
  have hf : Continuous f := continuous_slice (continuous_const.prodMk continuous_id)
  have hm : (e.symm z).2 ∈ interior (p '' K) := by
    rw [mem_interior_iff_mem_nhds]
    have he : f (e.symm z).2 = z := e.apply_symm_apply z
    have hs : f ⁻¹' K ∈ 𝓝 (e.symm z).2 :=
      hf.continuousAt.preimage_mem_nhds (mem_interior_iff_mem_nhds.mp (he.symm ▸ hz))
    exact Filter.mem_of_superset hs fun q hq ↦ ⟨f q, hq, by
      change (e.symm (e ((e.symm z).1, q))).2 = q
      rw [e.symm_apply_apply]⟩
  rw [Rat.interior_compact_eq_empty (hK.image hp)] at hm
  exact hm

end TopologyByExample.MADRationalCylinder
