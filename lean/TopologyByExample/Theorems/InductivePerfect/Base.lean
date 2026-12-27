/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.InductivePerfect.Bernstein
public import TopologyByExample.Theorems.InductivePerfect.FinitePoints
public import TopologyByExample.Theorems.MichaelMaps.Embedding

/-!
# A totally imperfect base for Michael's problem

Choose a Bernstein subset of the interval containing the ternary codes of
all finite-support sequences. It has only countable compact subsets, and
it meets every uncountable closed part of the Cantor set outside those codes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.MichaelMaps.Restriction

open scoped unitInterval OnePoint

/-- The properties required of the horizontal subspace of the interval. -/
structure Base (Y : Set I) : Prop where
  /-- The designated countable subset is present. -/
  contains : ∀ x ∈ short, ternary x ∈ Y
  /-- Every compact subset is countable. -/
  small : ∀ K : Set Y, IsCompact K → K.Countable
  /-- Every closed uncountable family of sequences has a point in the
  base with infinite support. -/
  meets : ∀ C : Set Bits, IsClosed C → ¬C.Countable →
    ∃ x ∈ C, ternary x ∈ Y ∧ x ∉ short

/-- A Bernstein extension provides such a base in ZFC. -/
theorem exists_base : ∃ Y : Set I, Base Y := by
  let e (x : Bits) : ℝ := (ternary x).val
  have he : Continuous e := continuous_subtypeVal.comp continuous_ternary
  have hi : Injective e := Subtype.val_injective.comp injective_ternary
  obtain ⟨B, hb, hs⟩ := bernstein_extension (short_countable.image e)
  let Y : Set I := Subtype.val ⁻¹' B
  refine ⟨Y, fun x hx ↦ ?_, fun K hk ↦ ?_, fun C hc hu ↦ ?_⟩
  · exact hb (mem_image_of_mem e hx)
  · let f (a : Y) : ℝ := a.val.val
    have hf : Continuous f := continuous_subtypeVal.comp continuous_subtypeVal
    have hi' : Injective f := Subtype.val_injective.comp Subtype.val_injective
    have hs' : (f '' K).Countable := by
      by_contra hn
      obtain ⟨_, ⟨a, _, rfl⟩, ha⟩ := (hs _ (hk.image hf).isClosed hn).2
      exact ha a.property
    exact (hs'.preimage hi').mono (subset_preimage_image _ _)
  · have hn : ¬(e '' C).Countable :=
      fun h ↦ hu ((h.preimage hi).mono (subset_preimage_image _ _))
    obtain ⟨_, ⟨x, hx, rfl⟩, hB, hd⟩ := (hs _ (hc.isCompact.image he).isClosed hn).1
    exact ⟨x, hx, hB, fun h ↦ hd (mem_image_of_mem e h)⟩

end TopologyByExample.MichaelMaps.Restriction
