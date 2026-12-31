/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactlyAnalyticMeasure
public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.TinyBundle047

/-!
# The bounding number and countable compact sets in K-analytic spaces

An eventual bound on a set of indices puts them in a countable union of compact boxes.
Consequently, if all compact sets are countable, an uncountable family of distinct points
can only be covered by an unbounded family of indices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Cardinal Topology

namespace TopologyByExample.CompactlyAnalytic

open CardinalCharacteristics

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The union over all indices eventually bounded by one function is countable. -/
theorem countable_biUnion_eventuallyLE {K : (ℕ → ℕ) → Set X}
    (hk : ∀ f, IsCompact (K f)) (hu : ∀ f U, IsOpen U → K f ⊆ U → ∀ᶠ g in 𝓝 f, K g ⊆ U)
    (hc : CompactSetsCountable X) (g : ℕ → ℕ) :
    (⋃ f ∈ {f : ℕ → ℕ | f ≤ᶠ[atTop] g}, K f).Countable := by
  let B (m : ℕ) := {f : ℕ → ℕ | ∀ n, f n ≤ max m (g n)}
  have hb (m : ℕ) : IsCompact (B m) := by
    simpa [B, Set.pi] using isCompact_univ_pi fun n ↦ (finite_Iic (max m (g n))).isCompact
  have hd : (⋃ m, ⋃ f ∈ B m, K f).Countable :=
    countable_iUnion fun m ↦ hc _ (isCompact_biUnion hk hu (hb m))
  refine hd.mono (iUnion₂_subset fun f hf ↦ ?_)
  obtain ⟨N, hN⟩ := eventually_atTop.mp hf
  obtain ⟨m, hm⟩ := ((finite_Iio N).image f).bddAbove
  have hfm : f ∈ B m := by
    intro n
    rcases lt_or_ge n N with hn | hn
    · exact le_max_of_le_left (hm (mem_image_of_mem f hn))
    · exact le_max_of_le_right (hN n hn)
  exact fun _ hx ↦ mem_iUnion.mpr ⟨m, mem_iUnion₂.mpr ⟨f, hfm, hx⟩⟩

/-- An uncountable K-analytic space with only countable compact sets forces
the bounding number to be aleph one. -/
theorem boundingNumber_eq_aleph_one (h : CompactlyAnalytic X)
    (hc : CompactSetsCountable X) (hn : ¬Countable X) : boundingNumber = aleph 1 := by
  have he : #(ULift.{u} OmegaOne) ≤ #X := by
    rw [mk_uLift, OrdinalCardinalities.omegaOne, lift_aleph, Ordinal.lift_one]
    exact aleph_one_le_iff.mpr (not_le.mp (mt mk_le_aleph0_iff.mp hn))
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp he
  let j : OmegaOne ↪ X := Equiv.ulift.symm.toEmbedding.trans e
  obtain ⟨K, hk, hu, hs⟩ := h
  choose f hf using fun a ↦ hs (j a)
  refine boundingNumber_eq_aleph_one_iff.mpr ⟨f, ?_⟩
  rintro ⟨g, hg⟩
  have hr : (j '' univ).Countable := by
    refine (countable_biUnion_eventuallyLE hk hu hc g).mono ?_
    rintro _ ⟨a, _, rfl⟩
    exact mem_iUnion₂.mpr ⟨f a, hg _ (mem_range_self a), hf a⟩
  have hω := countable_univ_iff.mp (countable_of_injective_of_countable_image j.injective.injOn hr)
  exact aleph0_lt_aleph_one.not_ge
    (OrdinalCardinalities.omegaOne.ge.trans (mk_le_aleph0_iff.mpr hω))

/-- When the bounding number exceeds aleph one, a K-analytic space with only
countable compact sets is countable. -/
theorem countable_of_compactSetsCountable (hb : boundingNumber ≠ aleph 1)
    (h : CompactlyAnalytic X) (hc : CompactSetsCountable X) : Countable X :=
  Classical.byContradiction fun hn ↦ hb (h.boundingNumber_eq_aleph_one hc hn)

end TopologyByExample.CompactlyAnalytic
