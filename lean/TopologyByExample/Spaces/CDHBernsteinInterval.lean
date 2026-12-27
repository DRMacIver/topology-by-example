/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CDHBernsteinOpen
public import Mathlib.Topology.MetricSpace.HausdorffAlexandroff
import Mathlib.Topology.TietzeExtension

/-!
# An interval in the real image of a Bernstein color

Project a product of two Cantor spaces onto one factor, and then onto
the unit interval. Every value has a whole Cantor set in its fiber.
An ambient extension thus works simultaneously for both colors.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CDHBernstein

open Cardinal

variable {V : Type} [TopologicalSpace V] [PolishSpace V] [PerfectSpace V] [Nonempty V]

/-- An ambient real-valued continuous map hitting the unit interval on
every Bernstein color. -/
theorem universal_image :
    ∃ f : V → ℝ, Continuous f ∧ ∀ X : Set V, Bernstein X → Icc (0 : ℝ) 1 ⊆ f '' X := by
  obtain ⟨F, hc, hu, _⟩ := inside (V := V) isOpen_univ univ_nonempty
  obtain ⟨e, _, he, hi⟩ := two_cantor hc hu
  obtain ⟨g, hg, hs⟩ := exists_nat_bool_continuous_surjective_of_compact unitInterval
  let h : C(Bits × Bits, ℝ) :=
    ⟨fun p ↦ (g p.1).val, continuous_subtypeVal.comp (hg.comp continuous_fst)⟩
  obtain ⟨f, hf⟩ := h.exists_extension' (he.isClosedEmbedding hi)
  refine ⟨f, f.continuous, fun X hX r hr ↦ ?_⟩
  obtain ⟨a, ha⟩ := hs ⟨r, hr⟩
  let l (b : Bits) := e (a, b)
  have hl : Continuous l := he.comp (continuous_const.prodMk continuous_id)
  have hinj : Injective l := fun _ _ h ↦ congrArg Prod.snd (hi h)
  have hm : ¬(range l).Countable := by
    rw [← le_aleph0_iff_set_countable, mk_range_eq _ hinj, card_bits]
    exact aleph0_lt_continuum.not_ge
  obtain ⟨_, ⟨b, rfl⟩, hb⟩ := (hX _ (isCompact_range hl).isClosed hm).1
  exact ⟨l b, hb, (congrFun hf (a, b)).trans (congrArg Subtype.val ha)⟩

end TopologyByExample.CDHBernstein
