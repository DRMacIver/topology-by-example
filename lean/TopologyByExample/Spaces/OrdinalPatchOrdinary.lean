/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalPatchExtent
public import TopologyByExample.Theorems.PseudocompactMeta
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.TinyBundle056

/-!
# Pseudocompact refinements

An initial segment is countable and clopen. Pseudocompactness forces all
these segments to be compact, so the topology does not change.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OrdinalPatches.System

open Set Filter Topology

variable (M : System)

/-- The refinement gives the usual ordinal topology. -/
def Ordinary : Prop := Continuous M.point

/-- The identification with the usual ordinal space in the ordinary case. -/
def homeo (h : M.Ordinary) : OmegaOne ≃ₜ M.Space :=
  { M.point with
    continuous_toFun := h
    continuous_invFun := continuous_val }

theorem ordinary_iff : M.Ordinary ↔ ∀ a, M.patch a ∈ 𝓝 a := by
  constructor
  · intro h a
    have hd := (M.open_patch a).preimage (show Continuous M.point from h)
    rw [preimage_image_eq _ M.point.injective] at hd
    exact hd.mem_nhds (M.mem a)
  intro h
  refine continuous_iff_continuousAt.mpr fun a ↦ ?_
  rw [ContinuousAt, M.nhds_eq, nhdsWithin_eq_nhds.mpr (h a)]
  exact tendsto_map

theorem initial_compact [PseudocompactSpace M.Space] (a : OmegaOne) :
    IsCompact (Space.val ⁻¹' Iic a : Set M.Space) := by
  classical
  let U : Set M.Space := Space.val ⁻¹' Iic a
  have ha : M.point a ∈ U := (mem_Iic.mpr (le_refl a))
  have hu : IsClopen U :=
    ⟨isClosed_Iic.preimage continuous_val, (OmegaOne.isOpen_Iic a).preimage continuous_val⟩
  let f : M.Space → M.Space := U.piecewise id fun _ ↦ M.point a
  have hf : Continuous f := continuous_piecewise (by simp [isClopen_iff_frontier_eq_empty.mp hu])
    continuous_id.continuousOn continuous_const.continuousOn
  have hm : ∀ x, f x ∈ U := fun x ↦ by
    by_cases hx : x ∈ U
    · simp [f, hx]
    · simpa [f, hx] using ha
  have hs : Function.Surjective (fun x ↦ (⟨f x, hm x⟩ : U)) :=
    fun x ↦ ⟨x, Subtype.ext (by simp [f, x.property])⟩
  have : PseudocompactSpace U := .of_surjective (hf.subtype_mk hm) hs
  have : Countable U := (OmegaOne.countable_Iic a).preimage M.point.symm.injective
  have : ParacompactSpace U := paracompactSpace_of_regularSpace_of_lindelofSpace
  exact isCompact_iff_compactSpace.mpr compactSpace_of_pseudocompact_metacompact

theorem ordinary_of_pseudocompact [PseudocompactSpace M.Space] : M.Ordinary := by
  refine M.ordinary_iff.mpr fun a ↦ ?_
  let K : Set M.Space := Space.val ⁻¹' Iic a \ M.point '' M.patch a
  have hk : IsCompact K := (M.initial_compact a).diff (M.open_patch a)
  have ha : a ∈ (Space.val '' K)ᶜ := by
    rintro ⟨⟨x⟩, hx, rfl⟩
    exact hx.2 (mem_image_of_mem M.point (M.mem x))
  refine mem_of_superset (inter_mem ((OmegaOne.isOpen_Iic a).mem_nhds
    (mem_Iic.mpr (le_refl a)))
    ((hk.image continuous_val).isClosed.isOpen_compl.mem_nhds ha)) ?_
  intro x hx
  by_contra h
  refine hx.2 ⟨M.point x, ⟨hx.1, ?_⟩, rfl⟩
  intro hp
  rw [← mem_preimage, preimage_image_eq _ M.point.injective] at hp
  exact h hp

theorem bounded_iff : (∀ S : Set M.Space, S.Countable → IsCompact (closure S)) ↔ M.Ordinary :=
  ⟨fun h ↦ by
    have := countablyCompactSpace_of_omegaBounded h
    exact M.ordinary_of_pseudocompact,
   fun h ↦ (Homeomorph.omegaBounded_iff (M.homeo h)).mp OmegaOne.omegaBounded⟩

theorem countably_compact_iff : CountablyCompactSpace M.Space ↔ M.Ordinary :=
  ⟨fun _ ↦ M.ordinary_of_pseudocompact,
    fun h ↦ countablyCompactSpace_of_omegaBounded (M.bounded_iff.mpr h)⟩

theorem pseudocompact_iff : PseudocompactSpace M.Space ↔ M.Ordinary :=
  ⟨fun _ ↦ M.ordinary_of_pseudocompact, fun h ↦ by
    have := M.countably_compact_iff.mpr h
    infer_instance⟩

theorem not_pseudocompact_of_diagonal (h : IsGδ (diagonal M.Space)) :
    ¬PseudocompactSpace M.Space := by
  intro hp
  have := M.countably_compact_iff.mpr (M.pseudocompact_iff.mp hp)
  exact M.noncompact (SatG.compact_of_countablyCompact_gdelta_diagonal h)

end TopologyByExample.OrdinalPatches.System
