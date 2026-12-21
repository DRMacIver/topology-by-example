/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NegativeSplit.Compact
public import Mathlib.Topology.Spectral.Basic

/-!
# Spectrality of the splitting compactum with negative coordinate tests

A basic open pulls back to a closed set of the compact Hausdorff space.
For an irreducible closed set, the basic opens it meets have a common
point in it, by compactness in the finer topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.NegativeSplit

section Criterion

variable {K X : Type*} [TopologicalSpace K] [CompactSpace K] [TopologicalSpace X]
  {f : K → X}

private theorem generic_of_pullback (hf : Continuous f) (hs : Function.Surjective f)
    (hb : IsTopologicalBasis {U : Set X | IsOpen U ∧ IsClosed (f ⁻¹' U)})
    {F : Set X} (hi : IsIrreducible F) (hc : IsClosed F) : ∃ x, IsGenericPoint x F := by
  let I := {U : Set X // IsOpen U ∧ IsClosed (f ⁻¹' U) ∧ (F ∩ U).Nonempty}
  let top : I := ⟨univ, isOpen_univ, isClosed_univ, (inter_univ F).symm ▸ hi.nonempty⟩
  have : Nonempty I := ⟨top⟩
  let D (U : I) := f ⁻¹' (F ∩ U.val)
  have hd : Directed (· ⊇ ·) D := by
    intro U V
    have hne := hi.isPreirreducible _ _ U.property.1 V.property.1
      U.property.2.2 V.property.2.2
    refine ⟨⟨U.val ∩ V.val, U.property.1.inter V.property.1,
      U.property.2.1.inter V.property.2.1, hne⟩, ?_, ?_⟩
    · exact fun _ h ↦ ⟨h.1, h.2.1⟩
    · exact fun _ h ↦ ⟨h.1, h.2.2⟩
  have hn (U : I) : (D U).Nonempty := hs.nonempty_preimage.mpr U.property.2.2
  have hcl (U : I) : IsClosed (D U) := (hc.preimage hf).inter U.property.2.1
  obtain ⟨p, hp⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    D hd hn (fun U ↦ (hcl U).isCompact) hcl
  have hm : f p ∈ F := (mem_iInter.mp hp top).1
  refine ⟨f p, isGenericPoint_iff_specializes.mpr fun x ↦
    ⟨fun h ↦ h.mem_closed hc hm, fun hx ↦ specializes_iff_forall_open.mpr ?_⟩⟩
  intro U ho hu
  obtain ⟨V, ⟨hv, hcv⟩, hxv, hs⟩ := hb.exists_subset_of_mem_open hu ho
  exact hs (mem_iInter.mp hp ⟨V, hv, hcv, x, hx, hxv⟩).2

/-- A compact cover of a T₀ space gives spectrality when opens with
closed preimage form a basis. -/
theorem spectral_of_pullback [T0Space X] (hf : Continuous f) (hs : Function.Surjective f)
    (hb : IsTopologicalBasis {U : Set X | IsOpen U ∧ IsClosed (f ⁻¹' U)}) :
    SpectralSpace X := by
  let B := {U : Set X | IsOpen U ∧ IsClosed (f ⁻¹' U)}
  have hr : IsTopologicalBasis (range (Subtype.val : B → Set X)) := by
    rw [Subtype.range_coe]
    exact hb
  have compact {U : Set X} (h : IsClosed (f ⁻¹' U)) : IsCompact U :=
    hs.image_preimage U ▸ h.isCompact.image hf
  exact {
    toCompactSpace := hs.compactSpace hf
    toQuasiSober := ⟨fun hi hc ↦ generic_of_pullback hf hs hb hi hc⟩
    toPrespectralSpace := .of_isTopologicalBasis hb (fun _ h ↦ compact h.2)
    toQuasiSeparatedSpace := .of_isTopologicalBasis hr fun U V ↦
      compact (U.property.2.inter V.property.2) }

end Criterion

open SplitCompactum

private theorem closed_avoid {F : Set (Set ℕ)} :
    IsClosed (Space.mk ⁻¹' avoid F) := by
  have he : Space.mk ⁻¹' avoid F = ⋂ i ∈ F, test i ⁻¹' {true}ᶜ := by
    ext
    simp [avoid, miss]
  rw [he]
  exact isClosed_biInter fun i _ ↦
    (isOpen_discrete ({true} : Set Bool)).isClosed_compl.preimage (continuous_test i)

/-- Negative tests and the isolated natural points give a compact open
basis whose elements are clopen in the original compactum. -/
theorem spectral : SpectralSpace Space := by
  refine spectral_of_pullback continuous_mk (fun x ↦ ⟨x.val, rfl⟩)
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_)
  intro x U hx hu
  by_cases hn : x ∈ range nat
  · obtain ⟨n, rfl⟩ := hn
    have he : Space.mk ⁻¹' {nat n} = {principal n} := by
      ext y
      exact ⟨fun h ↦ congrArg Space.val h, fun h ↦ congrArg Space.mk h⟩
    exact ⟨{nat n}, ⟨open_nat n, he ▸ isClosed_singleton⟩, rfl, singleton_subset_iff.mpr hx⟩
  obtain ⟨F, hf, hm, hs⟩ := basis hu hx hn
  exact ⟨avoid F, ⟨open_avoid hf, closed_avoid⟩, hm, hs⟩

end TopologyByExample.NegativeSplit
