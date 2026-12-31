/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColourGraph.FreeTests

/-!
# Combining prescriptions beyond a common bound

A family choosing one supported neighbourhood for each graph point
can only mention stages below a common spare test. A new prescription
may go far beyond this bound. To combine it with one of the original
neighbourhoods it suffices to find a common realization of the earlier part.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

/-- All tests used by a point-indexed family of countable prescriptions
precede a single spare test. -/
theorem common_spare (Q : Space → Pattern Marker Stage) (hc : ∀ y, (Q y).Countable) :
    ∃ i, ∀ y, Uses (Q y) (Iio (spare i)) := by
  have := seed_infinite
  have := ClopenRefinement.infinite_index Seed
  obtain ⟨k,hk⟩ := bound_countable (ClopenRefinement.bounded_index Seed)
    (fun d ↦ sites (Q (projection.symm d))) fun d ↦ sites_countable (hc _)
  obtain ⟨j,hj,hr⟩ := ClopenRefinement.repeats_schedule Seed ∅ univ k
  let p := (ClopenRefinement.listing Seed).symm j
  have he : spare p.2 = j := by
    change ClopenRefinement.listing Seed ((∅,univ),p.2) = j
    rw [← show p.1 = (∅,univ) from hr,Prod.mk.eta,Equiv.apply_symm_apply]
  refine ⟨p.2,fun y ↦ uses_of_sites ?_⟩
  rw [he,← projection.symm_apply_apply y]
  exact fun z hz ↦ lt_of_lt_of_le (hk _ z hz) hj

variable {P Q : Pattern Marker Stage} {i : Stage}

/-- Realize the part before a spare test while choosing the test's answer
and the colour arbitrarily. -/
theorem realize_before (hp : construction.Good univ P)
    (i : Stage) (b : Bool) (t : unitInterval) :
    ∃ y : Space, graph.base y ∈ construction.realize (restrictTo P (Iio (spare i))) ∧
      test i y = b ∧ graph.value y = t := by
  let e : Unit ↪ Stage := ⟨fun _ ↦ i,fun _ _ _ ↦ Subsingleton.elim _ _⟩
  have hm := hp.prefix (spare i)
  have hg := extend_spare { hm with uses := hm.uses.mono (subset_univ _) } e
    (fun _ h ↦ (lt_irrefl (spare i)) (hm.uses.sites h)) (fun _ ↦ b)
  obtain ⟨d,hd,ht⟩ := construction_independent.fill t isLowerSet_univ hg
  exact ⟨projection.symm d,box_anti subset_union_left hd,hd _ (Or.inr (mem_range_self ())),ht⟩

/-- Combine a long prescription with an earlier one, given a witness
that the earlier part of the first fits with the second. -/
theorem realize_together (hp : construction.Good univ P) (hq : construction.Good univ Q)
    (hu : Uses Q (Iio i)) {d : Seed}
    (h₁ : d ∈ construction.realize (restrictTo P (Iio i))) (h₂ : d ∈ construction.realize Q)
    (t : unitInterval) :
    ∃ z : Space, graph.base z ∈ construction.realize P ∧
      graph.base z ∈ construction.realize Q ∧ graph.value z = t := by
  have hm := hp.prefix i
  have hg : construction.Good (Iio i) (restrictTo P (Iio i) ∪ Q) := by
    refine ⟨hm.countable.union hq.countable,fun a ha ↦ ha.elim (hm.uses a) (hu a),
      consistent_of_mem (x := d) (a := initial) (f := construction.bit) ?_,?_⟩
    · exact fun q h ↦ h.elim (h₁ q) (h₂ q)
    intro j hj
    exact hj.elim (hm.supported.retain subset_union_left)
      (hq.supported.retain subset_union_right)
  obtain ⟨s,hs,ht⟩ := construction_independent.fill t isLowerSet_univ
    (hp.combine hg (subset_univ _) subset_union_left)
  exact ⟨projection.symm s,box_anti subset_union_left hs,
    box_anti (subset_union_right.trans subset_union_right) hs,ht⟩

end TopologyByExample.ColourGraph
