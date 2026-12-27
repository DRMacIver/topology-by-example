/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InitialRowsWindows
public import Mathlib.Topology.Spectral.Prespectral

/-!
# Compact open windows of unrestricted prefixes

For the family of all rows a finite test has a compact set of shortest
realizations. They generate the whole window by taking extensions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.InitialRows

variable {L : Type} [LinearOrder L]

private def segment (a : L) (u : L → Bool) : Point (univ : Set (L → Bool)) :=
  truncate a ⟨u, trivial⟩

private theorem continuous_segment (a : L) : Continuous (segment a) := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr fun u h ↦ ?_
  obtain ⟨F, hF, hf⟩ := window_mem (hu.mem_nhds (show segment a u ∈ U from h))
  refine Filter.mem_of_superset ((test_open F u).mem_nhds (show u ∈ test F u from
    fun _ _ ↦ rfl)) fun v hv ↦ hf ?_
  intro i hi
  have h' : i < a := hF i hi
  exact ⟨h', (ite_eq_left h').trans ((hv i hi).trans (ite_eq_left h').symm)⟩

omit [LinearOrder L] in
private theorem compact_test (F : Finset L) (u : L → Bool) : IsCompact (test F u) := by
  apply IsClosed.isCompact
  simp only [test, ofPred_forall]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_apply _) continuous_const

variable [Nonempty L] [NoMaxOrder L] [WellFoundedLT L]

/-- The shortest realizations form a compact set that meets the closure
of every singleton in the window. -/
theorem compact_window (F : Finset L) (u : L → Bool) :
    IsCompact (window univ F u) := by
  let T := {a : L | ∀ i ∈ F, i < a}
  let a := wellFounded_lt.min T (bound F)
  have ha : ∀ i ∈ F, i < a := wellFounded_lt.min_mem T (bound F)
  have hk := (compact_test F u).image (continuous_segment a)
  refine isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_
  obtain ⟨K, hK⟩ := hk.elim_finite_subcover U ho (by
    rintro _ ⟨v, hv, rfl⟩
    exact hc (truncate_mem (a := a) (y := ⟨v, mem_univ _⟩) ha hv))
  refine ⟨K, fun p hp ↦ ?_⟩
  have hm : a ≤ p.ht := le_of_not_gt
    (wellFounded_lt.not_lt_min T (show p.ht ∈ T from fun i hi ↦ (hp i hi).1))
  have hs : p ⤳ segment a p.bit :=
    specializes_iff.mpr ⟨hm, fun _ hi ↦ (ite_eq_left hi).symm⟩
  have he : p.bit ∈ test F u := fun i hi ↦ (hp i hi).2
  obtain ⟨j, hj, ht⟩ := mem_iUnion₂.mp (hK (mem_image_of_mem _ he))
  exact mem_iUnion₂.mpr ⟨j, hj, hs.mem_open (ho j) ht⟩

theorem prespectral : PrespectralSpace (Point (univ : Set (L → Bool))) where
  isTopologicalBasis := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun U hu ↦ hu.1) ?_
    intro p U hp hu
    obtain ⟨F, hF, hf⟩ := window_mem (hu.mem_nhds hp)
    exact ⟨_, ⟨window_open F p.bit, compact_window F p.bit⟩, self_mem hF, hf⟩

end TopologyByExample.InitialRows
