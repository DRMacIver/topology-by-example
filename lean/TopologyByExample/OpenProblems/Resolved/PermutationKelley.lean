/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PermutationKelley.Kelley
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer016

/-!
# The property of Kelley for permutation maps

The Vietoris neighborhood formulation of the property of Kelley agrees with the
subcontinuum hyperspace definition. Apply the varying-map theorem to a constant
sequence to answer Ingram, Problem 10, affirmatively.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.PermutationMaps

attribute [local instance] TopologicalSpace.vietoris

/-- The subcontinuum topology is induced from the Vietoris powerset topology. -/
theorem inducing_subcontinua (X : Type) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    IsInducing (fun K : SubcontinuumHyperspace X ↦ K.val.val) :=
  NonemptyCompacts.isEmbedding_coe.isInducing.comp
    ((TbeOp0508.vietoris X).isInducing.comp
      (IsInducing.subtypeVal (t := {K : VietorisHyperspace X | IsConnected K.val})))

/-- The open-family and subcontinuum-neighborhood formulations agree. -/
theorem kelley_iff (X : Type) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    HasPropertyOfKelley X ↔ IsContinuum X ∧ HasKelleyProperty X := by
  let v := fun K : SubcontinuumHyperspace X ↦ K.val.val
  have hv : IsInducing v := inducing_subcontinua X
  constructor
  · rintro ⟨hc, h⟩
    refine ⟨hc, fun K hk hn 𝒰 hu hku ↦ ?_⟩
    let V := {y : X | ∃ L : Set X, L ∈ 𝒰 ∧ IsCompact L ∧ IsConnected L ∧ y ∈ L}
    refine ⟨V, ?_, fun x hx ↦ ⟨K, hku, hk, hn, hx⟩, fun _ hy ↦ hy⟩
    apply isOpen_iff_mem_nhds.mpr
    rintro x ⟨L, hl, hlc, hln, hx⟩
    let B : SubcontinuumHyperspace X := ⟨⟨L, hlc.isClosed, hln.nonempty⟩, hln⟩
    obtain ⟨W, hw, hxw, hs⟩ := h x B hx (v ⁻¹' 𝒰) (hu.preimage hv.continuous) hl
    refine Filter.mem_of_superset (hw.mem_nhds hxw) fun y hy ↦ ?_
    obtain ⟨D, hd, hdy⟩ := hs y hy
    exact ⟨D.val.val, hd, D.val.property.1.isCompact, D.property, hdy⟩
  · rintro ⟨hc, h⟩
    refine ⟨hc, fun x K hx 𝒰 hu hk ↦ ?_⟩
    obtain ⟨𝒱, ho, rfl⟩ := hv.isOpen_iff.mp hu
    obtain ⟨V, hv', hsub, hl⟩ :=
      h K.val.val K.val.property.1.isCompact K.property 𝒱 ho hk
    refine ⟨V, hv', hsub hx, fun y hy ↦ ?_⟩
    obtain ⟨L, hL, hLc, hLn, hLy⟩ := hl y hy
    exact ⟨⟨⟨L, hLc.isClosed, hLn.nonempty⟩, hLn⟩, hL, hLy⟩

open PermutationKelley

/-- The inverse limit of any permutation map on the unit interval has the property
of Kelley. -/
theorem kelley : Opit2Ch18To37.IngramPermutationMapInverseLimitPropertyOfKelley := by
  intro n p f hn hf hi
  let g : ℕ → C(I, I) := fun _ ↦ ⟨f, hf⟩
  obtain ⟨ht, hk⟩ := permutation_sequence (f := g) hn (fun _ ↦ p) (fun _ ↦ hi)
  exact (kelley_iff (Space g)).mpr
    ⟨⟨ht, inferInstance, inferInstance, inferInstance⟩, hk⟩

end TopologyByExample.OpenProblems.Solutions.PermutationMaps
