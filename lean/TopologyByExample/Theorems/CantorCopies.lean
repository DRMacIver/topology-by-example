/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Spaces.CantorSetPerfect
import Mathlib.Topology.MetricSpace.Perfect

/-!
# Cantor copies and uncountable compact subsets

A Cantor copy is an uncountable compact set. The converse
holds whenever all compact subspaces are metrizable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample

/-- The space has a subspace homeomorphic to the Cantor set. -/
@[expose] def ContainsCantorSet (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ f : (ℕ → Bool) → X, IsEmbedding f

variable {X Y : Type*} [τ : TopologicalSpace X] [TopologicalSpace Y]

namespace ContainsCantorSet

/-- Every embedding preserves a Cantor copy. -/
theorem embedding (h : ContainsCantorSet X) {f : X → Y} (hf : IsEmbedding f) :
    ContainsCantorSet Y := by
  obtain ⟨g, hg⟩ := h
  exact ⟨_, hf.comp hg⟩

/-- A continuous injection into a Hausdorff space preserves a Cantor copy. -/
theorem image [T2Space Y] (h : ContainsCantorSet X) {f : X → Y} (hf : Continuous f)
    (hi : Injective f) : ContainsCantorSet Y := by
  obtain ⟨g, hg⟩ := h
  exact ⟨_, ((hf.comp hg.continuous).isClosedEmbedding (hi.comp hg.injective)).isEmbedding⟩

/-- Invariance of containing the Cantor set. -/
theorem invariant (e : X ≃ₜ Y) : ContainsCantorSet X ↔ ContainsCantorSet Y :=
  ⟨fun h ↦ embedding h e.isEmbedding, fun h ↦ embedding h e.symm.isEmbedding⟩

/-- A Cantor copy forces size at least the continuum. -/
theorem not_small (h : ContainsCantorSet X) : ¬ #X < 𝔠 := by
  obtain ⟨f, hf⟩ := h
  have he : #(ℕ → Bool) = 𝔠 := by simp
  apply not_lt_of_ge
  simpa only [he, lift_continuum, lift_uzero] using
    lift_mk_le_lift_mk_of_injective hf.injective

/-- The Cantor set is not scattered. -/
theorem not_scattered_cantor : ¬ ScatteredSpace (ℕ → Bool) := by
  intro h
  exact Set.univ_nonempty.ne_empty (h.eq_empty_of_preperfect _ PerfectSpace.univ_preperfect)

/-- A space containing a Cantor copy cannot be scattered. -/
theorem not_scattered (h : ContainsCantorSet X) : ¬ ScatteredSpace X := by
  obtain ⟨f, hf⟩ := h
  intro _
  exact not_scattered_cantor (ScatteredSpace.of_injective hf.injective hf.continuous)

/-- A Cantor copy prevents compacta from all being countable. -/
theorem not_compactSetsCountable (h : ContainsCantorSet X) : ¬ CompactSetsCountable X := by
  obtain ⟨f, hf⟩ := h
  intro hc
  have hu := hc _ (isCompact_range hf.continuous)
  have he : #(ℕ → Bool) = 𝔠 := by simp
  have : Countable (ℕ → Bool) := countable_univ_iff.mp (by simpa using hu.preimage hf.injective)
  have hle := Cardinal.mk_le_aleph0 (α := ℕ → Bool)
  rw [he] at hle
  exact aleph0_lt_continuum.not_ge hle

/-- An uncountable Polish space contains the Cantor set. -/
theorem of_polish [PolishSpace X] (h : ¬ Countable X) : ContainsCantorSet X := by
  obtain ⟨f, -, hf, hi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable
    (show ¬ (univ : Set X).Countable from fun hc ↦ h (countable_univ_iff.mp hc))
  exact ⟨f, (hf.isClosedEmbedding hi).isEmbedding⟩

/-- An uncountable compact metrizable space contains the Cantor set. -/
theorem of_compact_metrizable [CompactSpace X] [MetrizableSpace X] (h : ¬ Countable X) :
    ContainsCantorSet X := by
  let := metrizableSpaceMetric X
  exact of_polish h

end ContainsCantorSet

/-- In the absence of a Cantor copy, a continuous injection into a
metrizable space forces every compact subset to be countable. -/
theorem CompactSetsCountable.of_injective_no_cantor [MetrizableSpace Y]
    {f : X → Y} (hf : Continuous f) (hi : Injective f) (hn : ¬ ContainsCantorSet X) :
    CompactSetsCountable X := by
  intro K hk
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have he : IsEmbedding (fun a : K ↦ f a.val) :=
    ((hf.comp continuous_subtypeVal).isClosedEmbedding (hi.comp Subtype.val_injective)).isEmbedding
  have := he.metrizableSpace
  by_contra hu
  exact hn ((ContainsCantorSet.of_compact_metrizable (X := K)
    (fun hc ↦ hu hc.to_set)).embedding IsEmbedding.subtypeVal)

/-- In a submetrizable space every uncountable compact subset contains a
Cantor copy. -/
theorem CompactSetsCountable.of_no_cantor [h : SubmetrizableSpace X]
    (hn : ¬ ContainsCantorSet X) : CompactSetsCountable X := by
  obtain ⟨t, ht, hm⟩ := h.exists_metrizable_le
  exact @of_injective_no_cantor X X τ t hm id
    (@continuous_id_of_le X τ t ht) injective_id hn

end TopologyByExample
