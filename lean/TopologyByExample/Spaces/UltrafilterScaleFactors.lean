/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterScaleFailure
public import TopologyByExample.Spaces.MichaelScaleSeparation
public import TopologyByExample.Spaces.MichaelScaleInfinite

/-!
# Separation and covering obstructions in each member of a complementary pair

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics MichaelModification ScaleSets SelectionPrinciples CoverGames

namespace Pair

variable (p : Pair)

theorem codes_large : ¬p.fst.family.codes.Countable := by
  intro h
  refine p.fst.large (MapsTo.countable_of_injOn (f := rangeCode) ?_ p.fst.family.inj h)
  exact fun f hf ↦ ⟨f, hf, rfl⟩

theorem unbounded : IsUnbounded p.fst.family.members := by
  rintro ⟨g, hg⟩
  refine p.fst.large (Set.Countable.mono ?_ (Family.countable_of_eventual p.lindelof g))
  exact fun f hf ↦ ⟨hf, hg f hf⟩

theorem not_metric : ¬MetrizableSpace p.Space :=
  fun h ↦ p.unbounded (p.fst.family.metrizable_iff.mp h)

theorem nontrivial : Nontrivial p.Space := by
  by_contra hn
  have : Subsingleton p.Space := not_nontrivial_iff_subsingleton.mp hn
  exact MichaelModification.not_countable (D := finiteSupport) p.codes_large inferInstance

theorem has_isolated : HasIsolatedPoint p.Space := by
  have hi : (isolated finiteSupport p.fst.family.codes).Nonempty :=
    Set.ne_empty_iff_nonempty.mp fun he ↦ uncountable_isolated countable_finiteSupport
      p.codes_large (by rw [he]; exact countable_empty)
  obtain ⟨x, hx⟩ := hi
  exact ⟨x, open_singleton hx⟩

/-- Choose a side of the pair. -/
def side (b : Bool) := if b then p.swap else p

/-- A product with each coordinate selected from either side of the pair. -/
abbrev Product {I : Type} (c : I → Bool) := ∀ i, (p.side (c i)).Space

variable {I : Type} (c : I → Bool)

theorem nonempty : Nonempty (p.Product c) := by
  have (i : I) := (p.side (c i)).nontrivial
  infer_instance

theorem t2 : T2Space (p.Product c) := by
  have (i : I) : T2Space (p.side (c i)).Space := hausdorff
  infer_instance

end Pair

end TopologyByExample.MichaelScale
