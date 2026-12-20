/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LiftHull.Core
public import TopologyByExample.Spaces.LiftHull.Local
public import TopologyByExample.Spaces.LiftHull.Small
public import TopologyByExample.Theorems.NetworkHemicompact
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Theorems.CoverGames

/-!
# Cover games and compact tests on the lift space

The initial segments of the height order are relatively compact. Near zero
they form a countable π-base, yet none is contained in a compact set. They
give a Markov winning strategy in the Menger game and obstruct even the
selection principle for compact targets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LiftHull

open CoverGames

-- All results hold for an arbitrary admissible family.
set_option linter.concreteInstances false

variable [F : Family]

private theorem open_below (b : ℝ) : IsOpen {x | height x < b} := by
  simpa [basic] using open_basic b ∅ ∅ (by simp)

/-- There is a countable π-base despite every singleton failing to be a Gδ. -/
instance : CountablePiWeight Point where
  out := by
    obtain ⟨a, _, ha, ht⟩ := exists_seq_strictAnti_tendsto (0 : ℝ)
    let A (n : ℕ) := {x | height x < a n}
    refine ⟨range A, ⟨?_, ?_⟩, countable_range _⟩
    · rintro _ ⟨n, rfl⟩
      exact ⟨open_below _, nonempty_below (ha n)⟩
    rintro U ho ⟨x, hx⟩
    obtain ⟨b, hb, h⟩ := exists_cutoff (ho.mem_nhds hx)
    obtain ⟨n, hn⟩ := (ht.eventually (Iio_mem_nhds hb)).exists
    exact ⟨A n, mem_range_self _, fun _ h' ↦ h (h'.trans hn)⟩

/-- The space is a countable union of relatively compact open sets. -/
instance : SigmaRelative Point where
  out := by
    obtain ⟨a, _, ha, ht⟩ := exists_seq_strictMono_tendsto (1 : ℝ)
    refine ⟨fun n ↦ {x | height x < a n}, eq_univ_of_forall fun x ↦ ?_, fun n U hu ↦ ?_⟩
    · obtain ⟨i, hi⟩ := (ht.eventually (Ioi_mem_nhds (height_lt_one x))).exists
      exact mem_iUnion.mpr ⟨i, hi⟩
    have hw := wayBelowOpen_basic (a := 1) (b := a n) (lt_min (ha n) (ha n)) ∅ ∅ (by simp)
    obtain ⟨V, hv, hf, h⟩ := hw.2 U hu.2.1 (fun x _ ↦ by
      obtain ⟨W, hw', h⟩ := hu.2.2.2 {x} ⟨x, rfl⟩
      exact ⟨W, hw', h rfl⟩)
    exact ⟨V, hv, hf, fun _ hx ↦ h ⟨hx, by simp, by simp⟩⟩

/-- The ordinary Menger game has a Markov winning strategy. -/
theorem markovMenger : Wins .point .fin .current Point := markov_of_sigmaRelative

instance : LindelofSpace Point := menger_lindelof markovMenger.strategic.selection

/-- Every compact subset has empty interior. -/
instance : NowhereLocallyCompactSpace Point where
  out _ hk := eq_empty_of_forall_notMem fun _ hx ↦
    not_countable_of_mem_nhds (mem_interior_iff_mem_nhds.mp hx) (compact_countable hk)

/-- Low cutoffs eventually lie in every neighbourhood of any given point.
The compact bound forced by k-Menger would have nonempty interior. -/
theorem not_kMenger : ¬ Wins .compact .fin .sequence Point := by
  intro h
  obtain ⟨x⟩ : Nonempty Point := inferInstance
  obtain ⟨a, _, ha, ht⟩ := exists_seq_strictAnti_tendsto (0 : ℝ)
  let A (n : ℕ) := {y | height y < a n}
  have he : ∀ U : Set Point, IsOpen U → {x} ⊆ U → ∀ᶠ n in atTop, A n ⊆ U := by
    intro U ho hu
    obtain ⟨b, hb, hs⟩ := exists_cutoff (ho.mem_nhds (hu rfl))
    exact (ht.eventually (Iio_mem_nhds hb)).mono fun _ hn _ hy ↦ hs (hy.trans hn)
  obtain ⟨n, K, hk, hs⟩ := compact_bound_of_eventually_subset h isCompact_singleton A he
  obtain ⟨y, hy⟩ := nonempty_below (ha n)
  exact not_countable_of_mem_nhds (mem_of_superset ((open_below _).mem_nhds hy) hs)
    (compact_countable hk)

/-- The punctured level at any point meets all compact sets in finite sets,
although the puncture belongs to its closure. -/
theorem not_kOne : ¬ CompactlyCoherentSpace Point := by
  intro h
  obtain ⟨x⟩ : Nonempty Point := inferInstance
  let S := {y | height y = height x ∧ y ≠ x}
  have hc : IsClosed S := by
    apply (CompactlyCoherentSpace.isClosed_iff _).mpr
    intro K hk
    have hf : (K ∩ S).Finite := (finite_levels hk (height x)).subset fun _ hy ↦
      ⟨hy.1, hy.2.1⟩
    rw [← Subtype.preimage_coe_inter_self, inter_comm]
    exact hf.isClosed.preimage continuous_subtypeVal
  have hm : x ∈ S := hc.closure_eq ▸ (punctured_level x).1
  exact hm.2 rfl

/-- No point of the lift space is a Gδ point. -/
theorem not_gdeltaPoints : ¬ ∀ x : Point, IsGδ ({x} : Set Point) := by
  intro h
  obtain ⟨x⟩ : Nonempty Point := inferInstance
  exact not_countable_of_isGδ (h x) (singleton_nonempty x) (countable_singleton x)

end TopologyByExample.LiftHull
