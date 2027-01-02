/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Optimal.Matrix
public import TopologyByExample.Theorems.AlphaTriple.Endpoints
import all TopologyByExample.Theorems.AlphaTriple.Tails
import all TopologyByExample.Theorems.AlphaTriple.Hits
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Optimal realization from bounds on earlier labels

The cofinite and infinite row ideals of a scheduled matrix are computed
inside the prescribed ideal. The fibrewise selection arguments therefore
yield both timing rules. Together with the transversal requests this gives
optimal realization of every nested triple under the same hypothesis
that puts the pseudointersection number strictly below the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.Alpha.Triple

open TopologyByExample.Alpha.Matrix Choice Timing

variable {B H T : Set (Set ℕ)}

namespace Scheduled.Solution

variable {p : Ultrafilter ℕ} {J : Set (Set D)}

/-- All the tail rules allowed by the triple hold at the origin. -/
theorem tails (h : Solution J p B H T) (P : Set ℕ → Prop) (ht : TailTest B H P) :
    StaticTails (Raw.origin J) P := by
  rcases ht with ⟨E, he, hf⟩ | ⟨hh, hu⟩
  · exact tails_finite he hf
  refine staticTails_iff.mpr fun s hs hd ↦ ?_
  obtain ⟨E, he, hb⟩ := hu (fun n ↦ large p (s n))
    (fun n ↦ (h.allowed (hs n).2.2).cofinite)
    (fun _ _ h ↦ large_disjoint p (hd h))
  obtain ⟨A, ha, hw⟩ := Triple.cover h.point h.nested hh hb
  exact ⟨E, (h.row_iff hs (by nofun)).mpr ⟨A, ha, hw⟩, he⟩

/-- The concentrated and spread selections together solve every mixed test. -/
theorem infiniteHits (h : Solution J p B H T) (P : Set ℕ → Prop) (ht : Mixed H T P) :
    InfiniteHits (Raw.origin J) P := by
  intro s hs
  choose g hg using fun n ↦ choose_label (show (s n : Set D).Infinite from (hs n).2.1)
  obtain ⟨M, hm, L, hl, E, he, hw⟩ :=
    ht g (fun n ↦ used (s n)) fun n ↦ (h.allowed (hs n).2.2).hit
  obtain ⟨A, ha, hA⟩ := concentrated h.point h.nested s hm
  obtain ⟨C, hc, hC⟩ := spread h.point h.nested s hl
  refine ⟨E, (h.row_iff hs (by nofun)).mpr ⟨A ∪ C, ha.union h.nested hc, ?_⟩, he⟩
  intro n hn
  rcases hw n hn with ⟨hf, hm⟩ | hl
  · exact (hA n (g n) hm (hg n hf)).mono (inter_subset_inter Subset.rfl subset_union_left)
  exact (hC n hl).mono (inter_subset_inter Subset.rfl subset_union_right)

/-- The three prescribed ideals and all their compatible rules hold together. -/
theorem optimal (h : Solution J p B H T) : Optimal (Raw.origin J) B H T :=
  ⟨h.displays, h.four, h.tails, h.infiniteHits⟩

end Scheduled.Solution

/-- Every nested triple has an optimal realization at the unique nonisolated
point of a countable Hausdorff Fréchet–Urysohn space under the bounds on labels. -/
theorem realize_of_bounds (h : Forcing.RowBounds.Hypothesis) (hc : Nested B H T) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Ground x ∧ Optimal x B H T := by
  by_cases hb : B = univ
  · have hh := hc.infinite_full hb
    rw [hc.hit_full hh, hh, hb]
    exact ⟨_, _, _, Raw.ground ∅ (fun _ _ h ↦ h.elim),
      full_optimal Raw.all_converge (Raw.rows ∅ fun _ _ h ↦ h.elim) disjoint_rows⟩
  obtain ⟨J, _, hm⟩ := Scheduled.construct h hc hb
  exact ⟨_, _, _, Raw.ground J hm.tests.rows, hm.optimal⟩

end TopologyByExample.Alpha.Triple
