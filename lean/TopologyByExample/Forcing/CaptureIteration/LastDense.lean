/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureIteration.LastGraph
public import TopologyByExample.Forcing.CaptureIteration.DenseMap

/-!
# The quotient at a successor is equivalent to forcing with trees

For a common subtree choose one entry naming it and a single condition
of the prefix filter forcing both inclusions. Appending that entry
gives a common refinement in the quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {R : Requirement.{u}}
variable {i j k f g p q r e e' n ξ η Z d m y U X : ZFSet.{u}}

variable {G H : Set ZFSet.{u}} {I : C.Iter f (insert j j)} {T : ZFSet.{u}}

/-- Keep the last entry fixed while strengthening its prefix. -/
theorem Iter.push_mono (I : C.Iter f (insert j j)) (hl : I.prev.poset.Le p q)
    (he : e ∈ entries M.carrier wide) : I.poset.Le (push j p e) (push j q e) := by
  have hp := I.prev.mem_iff.mp hl.mem_left
  have hq := I.prev.mem_iff.mp hl.mem_right
  exact (I.push_push_iff hp he hq he).mpr
    ⟨hl, (I.laws j (ZFSet.mem_insert _ _)).refl hp he⟩

namespace Link

/-- A prefix in the filter can carry any entry into the quotient. -/
theorem push_mem (hG : IsGeneric I.prev.poset G) (hp : p ∈ G) (he : e ∈ entries M.carrier wide) :
    push j p e ∈ (remaining I hG).P := by
  have hp' := I.prev.mem_iff.mp (hG.subset hp)
  exact (I.mem_quotient I.prev hG).mpr ⟨hp'.push I.last_mem he, by rw [push_cut hp']; exact hp⟩

variable (L : Link I m U X)
include L

/-- If an entry denotes a subtree of the final condition, it can be attached to
a stronger prefix in the filter to give a refinement. -/
theorem push_refines (hG : IsGeneric I.prev.poset G) (hp : p ∈ (remaining I hG).P)
    (he : e ∈ entries M.carrier wide) (ht : val G (apply X e) ⊆ lastTree G X j p) :
    ∃ u ∈ G, I.poset.Le (push j u e) p := by
  obtain ⟨hp', hpg⟩ := (I.mem_quotient I.prev hG).mp hp
  by_cases hj : j ∈ dom p
  · rw [lastTree_of_mem hj] at ht
    obtain ⟨v, hv, htv⟩ := L.exists_test hG he (hp'.entry hj) ht
    obtain ⟨u, hu, huv, hup⟩ := hG.directed hv hpg
    have hu' := I.prev.mem_iff.mp (hG.subset hu)
    obtain ⟨-, hv', he'⟩ := I.prev.le_iff.mp huv
    exact ⟨u, hu, (I.push_iff hu' he hp').mpr ⟨hup, fun _ ↦
      (I.laws j (ZFSet.mem_insert _ _)).mono hu' hv' he' he (hp'.entry hj) htv⟩⟩
  exact ⟨_, hpg, (I.push_iff (hp'.cut I.prev.mem) he hp').mpr
    ⟨.refl (hG.subset hpg), fun h ↦ (hj h).elim⟩⟩

/-- Two simultaneous comparisons in the quotient can be realised by the very same entry. -/
theorem push_common (hG : IsGeneric I.prev.poset G) (hp : p ∈ (remaining I hG).P)
    (hq : q ∈ (remaining I hG).P) (he : e ∈ entries M.carrier wide)
    (htp : val G (apply X e) ⊆ lastTree G X j p) (htq : val G (apply X e) ⊆ lastTree G X j q) :
    ∃ u ∈ G, I.poset.Le (push j u e) p ∧ I.poset.Le (push j u e) q := by
  obtain ⟨u, hu, hup⟩ := L.push_refines hG hp he htp
  obtain ⟨v, hv, hvq⟩ := L.push_refines hG hq he htq
  obtain ⟨w, hw, hwu, hwv⟩ := hG.directed hu hv
  exact ⟨w, hw, I.poset.le_trans (I.push_mono hwu he) hup,
    I.poset.le_trans (I.push_mono hwv he) hvq⟩

/-- Reading the last tree defines a surjective map lifting common lower bounds. -/
theorem dense (hG : IsGeneric I.prev.poset G) :
    DenseMap (remaining I hG) (L.system hG).poset (lastTree G X j) := by
  refine ⟨L.graph hG, fun _ hp ↦ L.tree_mem hG ((I.mem_quotient I.prev hG).mp hp).1,
    ?_, fun _ _ ↦ L.mono hG, ?_⟩
  · intro T hT
    obtain ⟨e, he, ht⟩ := L.table.entry hG hT
    have h0 := I.prev.mem_iff.mp I.prev.poset.one_mem_P
    exact ⟨_, push_mem (I := I) hG hG.one_mem he, (lastTree_push h0 I.last_mem he).trans ht⟩
  intro p q T hp hq htp htq
  obtain ⟨e, he, hte⟩ := L.table.entry hG htp.mem_left
  obtain ⟨u, hu, hup, huq⟩ := L.push_common hG hp hq he
    (hte.symm ▸ ((L.system hG).le_iff.mp htp).2.2)
    (hte.symm ▸ ((L.system hG).le_iff.mp htq).2.2)
  have hur := push_mem (I := I) hG hu he
  exact ⟨_, (I.quotient_le I.prev hG).mpr ⟨hur, hp, hup⟩,
    (I.quotient_le I.prev hG).mpr ⟨hur, hq, huq⟩,
    (lastTree_push (I.prev.mem_iff.mp (hG.subset hu)) I.last_mem he).trans hte⟩

end Link

end Plan

end TopologyByExample.Forcing.CaptureIteration
