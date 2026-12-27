/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphOmit

/-!
# Injectivity of the inputs on a shortest conflict

Every repetition admits a factorization at the two occurrences.
The shorter-route hypothesis therefore forces pairwise distinctness
of the first coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

variable {a : Frame} {J : Jobs} {S : Set Plane} {d : Draft}
    {x y : Plane} {l : List Step}

private theorem pairwise_of_split (h : ∀ (L M R : List Step) (b c : Step),
    l = L ++ b :: (M ++ c :: R) → b.point.1 ≠ c.point.1) :
    l.Pairwise (fun b c ↦ b.point.1 ≠ c.point.1) := by
  induction l with
  | nil => exact List.Pairwise.nil
  | cons b l ih =>
    refine List.pairwise_cons.mpr ⟨?_, ih (fun L M R x y he ↦ h (b :: L) M R x y ?_)⟩
    · intro c hc
      obtain ⟨M, R, he⟩ := List.append_of_mem hc
      exact h [] M R b c (congrArg (b :: ·) he)
    exact congrArg (b :: ·) he

theorem Finished.distinct_inputs (f : Finished a J S d)
    (h : Route a.maps d x l y) (hx : x.1 ∉ domain S) (he : x.1 = y.1) (hn : x ≠ y)
    (hs : Shorter a.maps S d l.length) :
    Injective (fun i ↦ (l.get i).point.1) := by
  have hp : l.Pairwise (fun b c ↦ b.point.1 ≠ c.point.1) := by
    apply pairwise_of_split
    rintro L M R b c rfl hb
    exact hn (f.omit_repeat h hx he hs hb)
  have ht := List.pairwise_iff_get.mp hp
  intro i j hij
  rcases lt_trichotomy i j with hl | hl | hl
  · exact (ht i j hl hij).elim
  · exact hl
  exact (ht j i hl hij.symm).elim

end TopologyByExample.JonesGraph
