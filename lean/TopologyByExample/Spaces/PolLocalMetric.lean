/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Clopen
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.PolSpace
public import TopologyByExample.Theorems.LocalProperties

/-!
# Metrizable initial segments of Pol's space

On the sequences bounded by a fixed countable ordinal, countably many clopen sets
suffice to generate the refinement of the product topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Pol

noncomputable section

/-- The coordinate ordinals carry the discrete topology in the product. -/
local instance levelTopologyForCode : TopologicalSpace Level := ⊥
local instance discreteLevelForCode : DiscreteTopology Level := ⟨rfl⟩

private theorem continuous_coord : Continuous Space.coord :=
  continuous_inf_dom_left (t₂ := generateFrom (Set.range initial))
    (continuous_induced_dom (f := Space.coord) (t := inferInstance))

/-- Bounding all the coordinates by one ordinal gives a clopen set. -/
theorem isClopen_initial (a : Level) : IsClopen (initial a) := by
  refine ⟨?_, isOpen_initial a⟩
  have he : initial a = ⋂ n : ℕ, {x : Space | x.coord n < a} := by
    ext x
    simp [initial]
  rw [he]
  exact isClosed_iInter fun n ↦ (isClosed_discrete (Iio a)).preimage
    ((continuous_apply n).comp continuous_coord)

/-- Every sequence of countable ordinals has a strict countable upper bound. -/
theorem exists_mem_initial (x : Space) : ∃ a : Level, x ∈ initial a := by
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range x.coord)
  obtain ⟨a, ha⟩ := exists_gt b
  exact ⟨a, fun n ↦ (hb (mem_range_self n)).trans_lt ha⟩

private def code (a : Level) (x : initial a) : (ℕ → Level) × (Iio a → Bool) :=
  (x.val.coord, fun b ↦ (initial b.val).boolIndicator x.val)

private theorem continuous_code (a : Level) : Continuous (code a) := by
  refine (continuous_coord.comp continuous_subtypeVal).prodMk (continuous_pi fun b ↦ ?_)
  exact ((continuous_boolIndicator_iff_isClopen _).mpr
    (isClopen_initial b.val)).comp continuous_subtypeVal

private theorem continuous_of_code {Z : Type*} [TopologicalSpace Z] {a : Level}
    {f : Z → initial a} (h : Continuous (code a ∘ f)) :
    Continuous (Subtype.val ∘ f : Z → Space) := by
  refine continuous_inf_rng.mpr ⟨continuous_induced_rng.mpr ?_, continuous_generateFrom_iff.mpr ?_⟩
  · exact h.fst
  rintro _ ⟨b, rfl⟩
  by_cases hb : b < a
  · rw [← preimage_boolIndicator_true (initial b), ← preimage_comp]
    exact (isOpen_discrete ({true} : Set Bool)).preimage
      ((continuous_apply (⟨b, hb⟩ : Iio a)).comp h.snd)
  · have he : (Subtype.val ∘ f) ⁻¹' initial b = univ :=
      eq_univ_of_forall fun z n ↦ ((f z).property n).trans_le (le_of_not_gt hb)
    rw [he]
    exact isOpen_univ

private theorem isEmbedding_code (a : Level) : IsEmbedding (code a) := by
  refine ⟨⟨le_antisymm (continuous_iff_le_induced.mp (continuous_code a)) ?_⟩, ?_⟩
  · let : TopologicalSpace (initial a) := induced (code a) inferInstance
    have hc : Continuous (code a ∘ id) := continuous_induced_dom
    exact continuous_iff_le_induced.mp (continuous_of_code hc)
  · intro x y h
    apply Subtype.ext
    have hh := congrArg Prod.fst h
    exact congrArg Space.mk (show x.val.coord = y.val.coord from hh)

/-- Each initial segment embeds in a product of countably many discrete spaces. -/
theorem metrizable_initial (a : Level) : MetrizableSpace (initial a) := by
  have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  exact (isEmbedding_code a).metrizableSpace

/-- The initial segments are metrizable open neighbourhoods covering Pol's space. -/
theorem locallyMetrizable : LocallyMetrizableSpace Space := by
  constructor
  intro x
  obtain ⟨a, ha⟩ := exists_mem_initial x
  exact ⟨initial a, (isOpen_initial a).mem_nhds ha, metrizable_initial a⟩

end
end TopologyByExample.Pol
