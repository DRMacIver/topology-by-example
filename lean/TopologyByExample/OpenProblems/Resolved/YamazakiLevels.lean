/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.Resolved.YamazakiShrink

/-!
# Combining countably many levels of disjoint open sets

Suppose every point of a closed discrete family gets its prescribed
label at some level. Shrink the cover by the open regions where a
given level labels the family correctly. Inside each shrunken region,
a point of the family avoids the closure of every *other* label taken
together. We may therefore delete the closures of conflicting earlier
labels without losing any points that we must cover.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.Yamazaki

variable {X ι : Type} [TopologicalSpace X]

private theorem labels_cover (F : ι → Set X) (hc : ∀ i, IsClosed (F i))
    (hd : IsDiscreteFamily F) (E : ℕ → ι → Set X) (ho : ∀ n i, IsOpen (E n i))
    (he : ∀ i, ∀ x ∈ F i, ∃ n, x ∈ E n i) (x : X) :
    ∃ n, x ∈ interior {y | ∀ i, y ∈ F i → y ∈ E n i} := by
  obtain ⟨U, hu, hx, hU⟩ := hd x
  by_cases h : ∃ i, (U ∩ F i).Nonempty
  · obtain ⟨i, hi⟩ := h
    by_cases hxi : x ∈ F i
    · obtain ⟨n, hn⟩ := he i x hxi
      refine ⟨n, mem_interior_iff_mem_nhds.mpr
        (Filter.mem_of_superset ((hu.inter (ho n i)).mem_nhds ⟨hx, hn⟩) ?_)⟩
      intro y hy j hj
      obtain rfl := hU i j hi ⟨y, hy.1, hj⟩
      exact hy.2
    · refine ⟨0, mem_interior_iff_mem_nhds.mpr
        (Filter.mem_of_superset ((hu.sdiff (hc i)).mem_nhds ⟨hx, hxi⟩) ?_)⟩
      intro y hy j hj
      obtain rfl := hU i j hi ⟨y, hy.1, hj⟩
      exact False.elim (hy.2 hj)
  · refine ⟨0, mem_interior_iff_mem_nhds.mpr (Filter.mem_of_superset (hu.mem_nhds hx) ?_)⟩
    exact fun y hy j hj ↦ False.elim (h ⟨j, y, hy, hj⟩)

/-- Combine disjoint open expansions on countably many levels. -/
public theorem combine [NormalSpace X] [CountablyParacompactSpace X]
    (F : ι → Set X) (hc : ∀ i, IsClosed (F i)) (hd : IsDiscreteFamily F)
    (E : ℕ → ι → Set X) (ho : ∀ n i, IsOpen (E n i))
    (hp : ∀ n, Pairwise (fun i j ↦ Disjoint (E n i) (E n j)))
    (he : ∀ i, ∀ x ∈ F i, ∃ n, x ∈ E n i) :
    ∃ U : ι → Set X, (∀ i, IsOpen (U i) ∧ F i ⊆ U i) ∧
      Pairwise (fun i j ↦ Disjoint (U i) (U j)) := by
  let V (n : ℕ) := interior {y | ∀ i, y ∈ F i → y ∈ E n i}
  obtain ⟨W, hw, hwc⟩ := shrink V (fun _ ↦ isOpen_interior) (labels_cover F hc hd E ho he)
  have correct (n : ℕ) (x : X) (hx : x ∈ closure (W n)) (i : ι) (hi : x ∈ F i) :
      x ∈ E n i := interior_subset ((hw n).2 hx) i hi
  let A (n : ℕ) (i : ι) := W n ∩ E n i
  let bad (n : ℕ) (i : ι) := {x | ∃ j, i ≠ j ∧ x ∈ A n j}
  have avoid (i : ι) (x : X) (hx : x ∈ F i) (n : ℕ) : x ∉ closure (bad n i) := by
    intro h
    have hw' : x ∈ closure (W n) :=
      closure_mono (show bad n i ⊆ W n from by rintro _ ⟨_, _, hj⟩; exact hj.1) h
    obtain ⟨y, hy, j, hij, hj⟩ := mem_closure_iff.mp h _ (ho n i) (correct n x hw' i hx)
    exact Set.disjoint_left.mp (hp n hij) hy hj.2
  let R (n : ℕ) (i : ι) := A n i \ ⋃ m ∈ Iio n, closure (bad m i)
  refine ⟨fun i ↦ ⋃ n, R n i, fun i ↦ ⟨isOpen_iUnion fun n ↦ ?_, ?_⟩, ?_⟩
  · exact (((hw n).1).inter (ho n i)).sdiff
      ((finite_Iio n).isClosed_biUnion fun _ _ ↦ isClosed_closure)
  · intro x hx
    obtain ⟨n, hn⟩ := hwc x
    refine mem_iUnion.mpr ⟨n, ⟨hn, correct n x (subset_closure hn) i hx⟩, ?_⟩
    intro h
    obtain ⟨m, _, hm⟩ := mem_iUnion₂.mp h
    exact avoid i x hx m hm
  · intro i j hij
    refine Set.disjoint_left.mpr fun x hi hj ↦ ?_
    obtain ⟨n, hn⟩ := mem_iUnion.mp hi
    obtain ⟨m, hm⟩ := mem_iUnion.mp hj
    rcases lt_trichotomy n m with h | rfl | h
    · exact hm.2 (mem_iUnion₂.mpr ⟨n, h, subset_closure ⟨i, hij.symm, hn.1⟩⟩)
    · exact Set.disjoint_left.mp (hp _ hij) hn.1.2 hm.1.2
    · exact hn.2 (mem_iUnion₂.mpr ⟨m, h, subset_closure ⟨j, hij, hm.1⟩⟩)

end TopologyByExample.OpenProblems.Resolved.Yamazaki
