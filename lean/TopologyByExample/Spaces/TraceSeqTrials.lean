/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TraceSeqRecovery

/-!
# Convergent centres and coefficient lists

A sequence of distinct accumulating copies admits simultaneous subsequential limits in the
Cantor space and in a countable power of the extended line.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

/-- Analytic copies in which the real trace of a set accumulates at the given point. -/
def touching (A : Set ℝ) (x : ℝ) : Set Motion := {g | x ∈ closure (A ∩ g.copy)}

/-- A sequence of copies with limiting centres and coefficients. -/
structure Trials (A : Set ℝ) (x : ℝ) where
  /-- Chosen motions. -/
  g : ℕ → Motion
  /-- The branch corresponding to x under each motion. -/
  a : ℕ → Branch
  /-- Limit of the centres. -/
  t : Branch
  /-- Limit of the coefficient lists. -/
  L : ℕ → EReal
  distinct : Injective g
  centre : ∀ n, (g n).val (code (a n)) = x
  trace : ∀ n, ∃ᶠ u in 𝓝 (a n), (g n).val (code u) ∈ A
  aLim : Tendsto a atTop (𝓝 t)
  seriesLim : Tendsto (fun n ↦ (g n).seriesAt (code (a n))) atTop (𝓝 L)

variable {A : Set ℝ} {x : ℝ}

theorem touch_cantor {g : Motion} (h : g ∈ touching A x) :
    ∃ a, g.val (code a) = x ∧ ∃ᶠ u in 𝓝 a, g.val (code u) ∈ A := by
  obtain ⟨a, rfl⟩ := closure_minimal inter_subset_right g.compact.isClosed h
  have he := (g.val.continuous.comp code_continuous).isClosedEmbedding
    (g.val.injective.comp code_injective)
  refine ⟨a, rfl, (mem_closure_iff_frequently (s := (g.val ∘ code) ⁻¹' A)).mp ?_⟩
  rw [he.isEmbedding.isInducing.closure_eq_preimage_closure_image,
    image_preimage_eq_inter_range]
  exact h

theorem trials_exist (h : (touching A x).Infinite) : Nonempty (Trials A x) := by
  let m := h.natEmbedding _
  let g : ℕ → Motion := fun n ↦ (m n).val
  choose a ha hh using fun n ↦ touch_cantor (g := g n) (m n).property
  let f := fun n ↦ (a n, (g n).seriesAt (code (a n)))
  obtain ⟨⟨t, L⟩, s, hs, ht⟩ := CompactSpace.tendsto_subseq f
  exact ⟨⟨g ∘ s, a ∘ s, t, L,
    (Subtype.val_injective.comp m.injective).comp hs.injective,
    fun i ↦ ha _, fun i ↦ hh _, ht.fst_nhds, ht.snd_nhds⟩⟩

end TopologyByExample.RankedTrace
