/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaScatteredFan
public import TopologyByExample.Theorems.AlphaWeakClusterAbsorb
public import TopologyByExample.Theorems.AlphaWeakClusterCharacter
public import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.Subspaces.LocallyClosed
import all TopologyByExample.Theorems.AlphaCsNetwork
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Weak bases near the nonisolated points

A countable cs*-network on an open neighbourhood suffices for the
ambient point, since a converging set lies eventually there.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Local countability inside the nonisolated subspace is equivalent to
having only countably many of these points near each point of the ambient space. -/
theorem locallyCountable_nonisolated_iff :
    LocallyCountableSpace {x : X | ¬IsOpen ({x} : Set X)} ↔
      ∀ x : X, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ {y ∈ V | ¬IsOpen ({y} : Set X)}.Countable := by
  let D := {x : X | ¬IsOpen ({x} : Set X)}
  constructor
  · intro h x
    by_cases hx : IsOpen ({x} : Set X)
    · exact ⟨{x}, hx, rfl, (countable_singleton x).mono fun _ h ↦ h.1⟩
    obtain ⟨S, hs, hc⟩ := h.out ⟨x, hx⟩
    obtain ⟨U, hu, ho, hy⟩ := mem_nhds_iff.mp hs
    obtain ⟨V, hv, rfl⟩ := IsEmbedding.subtypeVal.isOpen_iff.mp ho
    refine ⟨V, hv, hy, (hc.image Subtype.val).mono fun y h ↦ ?_⟩
    exact ⟨⟨y, h.2⟩, hu h.1, rfl⟩
  intro h
  constructor
  intro x
  obtain ⟨V, hv, hx, hc⟩ := h x.val
  have hp : ((Subtype.val : D → X) ⁻¹' {y ∈ V | ¬IsOpen ({y} : Set X)}).Countable :=
    hc.preimage Subtype.val_injective
  refine ⟨(Subtype.val : D → X) ⁻¹' V, (hv.preimage continuous_subtypeVal).mem_nhds hx,
    hp.mono fun y h ↦ ?_⟩
  change y.val ∈ {z ∈ V | ¬IsOpen ({z} : Set X)}
  exact ⟨h, y.property⟩

/-- A countable family on an open neighbourhood deals with the tail of
each converging set at the ambient point. -/
theorem Alpha.CountableCsStar.of_neighbourhoods
    (h : ∀ x : X, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ CountableCsStar V) : CountableCsStar X := by
  intro x
  obtain ⟨V, hv, hx, hs⟩ := h x
  obtain ⟨L, hl, ht⟩ := hs ⟨x, hx⟩
  refine ⟨Set.image (Subtype.val : V → X) '' L, hl.image _, fun U hu hxu S hi hc ↦ ?_⟩
  let T := (Subtype.val : V → X) ⁻¹' S
  have hi' : T.Infinite := by
    intro hf
    refine hi (((hf.image Subtype.val).union (hc _ (hv.mem_nhds hx))).subset fun y hy ↦ ?_)
    by_cases h : y ∈ V
    · exact .inl ⟨⟨y, h⟩, hy, rfl⟩
    exact .inr ⟨hy, h⟩
  have hc' : Alpha.Converges (⟨x, hx⟩ : V) T := by
    intro W hw
    rw [nhds_subtype_eq_comap] at hw
    obtain ⟨O, ho, hw'⟩ := mem_comap.mp hw
    exact ((hc _ ho).preimage Subtype.val_injective.injOn).subset fun y hy ↦
      ⟨hy.1, fun h ↦ hy.2 (hw' h)⟩
  obtain ⟨W, hw, hsub, hit⟩ := ht _ (hu.preimage continuous_subtypeVal) hxu T hi' hc'
  refine ⟨_, mem_image_of_mem _ hw, image_subset_iff.mpr hsub,
    (hit.image Subtype.val_injective.injOn).mono ?_⟩
  rintro _ ⟨y, hy, rfl⟩
  exact ⟨mem_image_of_mem _ hy.1, hy.2⟩

namespace RadialMore.Weak

variable [Weak X]

/-- A locally countable subspace of nonisolated points suffices for
countable cs*-character. -/
theorem csStar_of_nonisolated
    (h : LocallyCountableSpace {x : X | ¬IsOpen ({x} : Set X)}) : Alpha.CountableCsStar X := by
  apply Alpha.CountableCsStar.of_neighbourhoods
  intro x
  obtain ⟨V, hv, hx, hc⟩ := locallyCountable_nonisolated_iff.mp h x
  have : Weak V := Subspaces.weaklyFirstCountable IsEmbedding.subtypeVal
    hv.isOpenEmbedding_subtypeVal.isOpen_range.isLocallyClosed
  refine ⟨V, hv, hx, Alpha.CountableCsStar.of_clusterPt fun _ ↦ ?_⟩
  refine (hc.preimage Subtype.val_injective).mono fun y hy ↦ ?_
  change y.val ∈ {z ∈ V | ¬IsOpen ({z} : Set X)}
  refine ⟨y.property, fun he ↦ hy.2 ?_⟩
  have hsing : ({y} : Set V) = Subtype.val ⁻¹' {y.val} := by
    ext z
    exact Subtype.ext_iff
  rw [hsing]
  exact he.preimage continuous_subtypeVal

/-- Two consequences of local countability away from the isolated points. -/
theorem of_nonisolated (h : LocallyCountableSpace {x : X | ¬IsOpen ({x} : Set X)}) :
    (FanTightness .fin X → FirstCountableTopology X) ∧
      (Alpha.Space .four X → Alpha.Space .one X) :=
  ⟨fun _ ↦ first_of_local_nonisolated (locallyCountable_nonisolated_iff.mp h),
    fun _ ↦ (csStar_of_nonisolated h).unrestricted.1⟩

end RadialMore.Weak

end TopologyByExample
