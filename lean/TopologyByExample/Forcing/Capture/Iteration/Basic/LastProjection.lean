/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.LastMap
public import TopologyByExample.Forcing.Capture.Iteration.Basic.DenseMap

/-!
# The last coordinate is a dense image of the quotient

Appending a single entry can realize any common strengthening of two
readings. One condition in the prefix filter can force both comparisons.
This gives a map lifting prescribed common lower bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan

open TransitiveModel CapturePatterns

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {G : Set ZFSet.{u}}
  {j f X p q t n e a b : ZFSet.{u}} {I : C.Iter f (insert j j)}
  {hg : IsGeneric I.prev.poset G} {Q : ForcingPoset (M.extend _ hg).carrier}

/-- Keep the last entry fixed while strengthening its prefix. -/
theorem Iter.push_mono (I : C.Iter f (insert j j)) (hl : I.prev.poset.Le p q)
    (he : e ∈ entries M.carrier wide) : I.poset.Le (push j p e) (push j q e) := by
  have hp := I.prev.mem_iff.mp hl.mem_left
  have hq := I.prev.mem_iff.mp hl.mem_right
  exact (I.push_push_iff hp he hq he).mpr
    ⟨hl, (I.laws j (ZFSet.mem_insert _ _)).refl hp he⟩

/-- Any entry can be attached to a prefix belonging to the generic. -/
theorem Iter.push_mem (I : C.Iter f (insert j j)) (hg : IsGeneric I.prev.poset G)
    (hp : p ∈ G) (he : e ∈ entries M.carrier wide) :
    push j p e ∈ (I.quotient I.prev hg).P := by
  have hp' := I.prev.mem_iff.mp (hg.subset hp)
  exact (I.mem_quotient I.prev hg).mpr ⟨hp'.push I.last_mem he, by rw [push_cut hp']; exact hp⟩

namespace LastMap

variable (B : LastMap I X hg Q)

theorem push_refines (hp : p ∈ (I.quotient I.prev hg).P)
    (he : e ∈ entries M.carrier wide) (ht : val G (apply X e) ⊆ B.read p) :
    ∃ u ∈ G, I.poset.Le (push j u e) p := by
  obtain ⟨hp', hpg⟩ := (I.mem_quotient I.prev hg).mp hp
  by_cases hj : j ∈ dom p
  · rw [B.read_of_mem hj] at ht
    obtain ⟨v, hv, htv⟩ := (B.test he (hp'.entry hj)).mp ht
    obtain ⟨u, hu, huv, hup⟩ := hg.directed hv hpg
    have hu' := I.prev.mem_iff.mp (hg.subset hu)
    obtain ⟨-, hv', he'⟩ := I.prev.le_iff.mp huv
    exact ⟨u, hu, (I.push_iff hu' he hp').mpr ⟨hup, fun _ ↦
      (I.laws j (ZFSet.mem_insert _ _)).mono hu' hv' he' he (hp'.entry hj) htv⟩⟩
  exact ⟨_, hpg, (I.push_iff (hp'.cut I.prev.mem) he hp').mpr
    ⟨.refl (hg.subset hpg), fun h ↦ (hj h).elim⟩⟩

theorem push_common (hp : p ∈ (I.quotient I.prev hg).P) (hq : q ∈ (I.quotient I.prev hg).P)
    (he : e ∈ entries M.carrier wide)
    (htp : val G (apply X e) ⊆ B.read p) (htq : val G (apply X e) ⊆ B.read q) :
    ∃ u ∈ G, I.poset.Le (push j u e) p ∧ I.poset.Le (push j u e) q := by
  obtain ⟨u, hu, hup⟩ := B.push_refines hp he htp
  obtain ⟨v, hv, hvq⟩ := B.push_refines hq he htq
  obtain ⟨w, hw, hwu, hwv⟩ := hg.directed hu hv
  exact ⟨w, hw, I.poset.le_trans (I.push_mono hwu he) hup,
    I.poset.le_trans (I.push_mono hwv he) hvq⟩

/-- Identify the quotient with forcing in Q. -/
theorem dense : DenseMap (I.quotient I.prev hg) Q B.read := by
  refine ⟨B.graph, fun _ hp ↦ B.mem ((I.mem_quotient I.prev hg).mp hp).1,
    ?_, fun _ _ ↦ B.mono, ?_⟩
  · intro t ht
    obtain ⟨e, he, ht⟩ := B.entry ht
    have h0 := I.prev.mem_iff.mp I.prev.poset.one_mem_P
    exact ⟨_, I.push_mem hg hg.one_mem he, (B.read_push h0 he).trans ht⟩
  intro p q t hp hq htp htq
  obtain ⟨e, he, hte⟩ := B.entry htp.mem_left
  obtain ⟨u, hu, hup, huq⟩ := B.push_common hp hq he
    (hte.symm ▸ (B.le.mp htp).2.2) (hte.symm ▸ (B.le.mp htq).2.2)
  have hur := I.push_mem hg hu he
  exact ⟨_, (I.quotient_le I.prev hg).mpr ⟨hur, hp, hup⟩,
    (I.quotient_le I.prev hg).mpr ⟨hur, hq, huq⟩,
    (B.read_push (I.prev.mem_iff.mp (hg.subset hu)) he).trans hte⟩

end LastMap

end TopologyByExample.Forcing.CaptureIteration.Plan
