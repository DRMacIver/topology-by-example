/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteLeftRays
public import TopologyByExample.Theorems.CompactOuterCharacter
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Outer bases in the cofinite sum of left rays

Taking the downward closure within each row and adjoining all sufficiently
late rows gives a countable outer base for every nonempty set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CofiniteLeftRays

/-- Every nonempty subset has countable outer character. -/
theorem outerBase {K : Set Space} (hk : K.Nonempty) :
    (𝓝ˢ K).IsCountablyGenerated := by
  let V (n : ℕ) := {x : Space | n ≤ x.row ∨ ∃ a, Space.mk x.row a ∈ K ∧ x.pos ≤ a}
  have ho (n : ℕ) : IsOpen (V n) := by
    refine ⟨fun m ↦ Topology.IsLowerSet.isOpen_iff_isLowerSet.mpr ?_,
      fun _ ↦ ⟨n, fun _ h _ ↦ .inl h⟩⟩
    intro a b hab h
    rcases h with hl | ⟨c, hc, hl⟩
    · exact .inl hl
    exact .inr ⟨c, hc, hab.trans hl⟩
  have hs (n : ℕ) : K ⊆ V n := fun x hx ↦ .inr ⟨x.pos, hx, le_rfl⟩
  suffices (𝓝ˢ K).HasBasis (fun _ : ℕ ↦ True) V from this.isCountablyGenerated
  refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩
  · obtain ⟨W, hw, hc, he⟩ := mem_nhdsSet_iff_exists.mp hu
    obtain ⟨n, hn⟩ := hw.2 (hk.mono hc)
    refine ⟨n, trivial, fun x hx ↦ he ?_⟩
    rcases hx with hl | ⟨a, ha, hl⟩
    · exact hn x.row hl x.pos
    exact Topology.IsLowerSet.isOpen_iff_isLowerSet.mp (hw.1 x.row) hl (hc ha)
  rintro ⟨n, -, hn⟩
  exact mem_of_superset ((ho n).mem_nhdsSet.mpr (hs n)) hn

/-- In particular each compact set has countable character. -/
theorem countableType : CountableTypeSpace Space := by
  intro K hk
  rcases K.eq_empty_or_nonempty with rfl | hn
  · exact ⟨_, empty_subset _, isCompact_singleton, outerBase (singleton_nonempty ⟨0, ⊥⟩)⟩
  exact ⟨K, Subset.rfl, hk, outerBase hn⟩

/-- Singletons give the pointwise bases. -/
theorem firstCountable : FirstCountableTopology Space :=
  ⟨fun x ↦ by rw [← nhdsSet_singleton]; exact outerBase (singleton_nonempty x)⟩

/-- No compact set can contain a whole row. -/
theorem nowhereLocallyCompact : NowhereLocallyCompactSpace Space := by
  constructor
  intro K hk
  apply eq_empty_of_forall_notMem
  intro x hx
  obtain ⟨n, hn⟩ := (show IsOpen (interior K) from isOpen_interior).2 ⟨x, hx⟩
  obtain ⟨a, ha⟩ := LeftRay.bddAbove_of_countable ((compactSetsCountable K hk).image Space.pos)
  obtain ⟨b, hb⟩ := exists_gt a
  exact hb.not_ge (ha (show b ∈ Space.pos '' K from
    ⟨⟨n, b⟩, interior_subset (hn n le_rfl b), rfl⟩))

end TopologyByExample.CofiniteLeftRays
