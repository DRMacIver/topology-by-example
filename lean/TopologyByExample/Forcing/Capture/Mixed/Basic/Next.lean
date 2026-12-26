/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Basic.Valid

/-!
# Successor stages in their construction universe

At this point the real forcing at the next coordinate has yet to
be applied. The two-step interpretation here uses just the current
horizontal generic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G J : Set ZFSet.{u}}
  {A B C D E F H I K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z α β γ δ κ : ZFSet.{u}}


namespace Layout

variable {L : Layout M}

/-- The property selecting the next order in the current universe. -/
def NextTest {hi : i ∈ L.δ} (hg : IsGeneric (L.hor hi) G) (x : ZFSet.{u}) :=
  Next L.recipe (L.world hg).carrier x (val G (L.code i))
    (val G (check ∅ (record (L.pat hi)))) (val G (check ∅ (insert i i)))

/-- The new stage label belongs to the current extension. -/
theorem succ_mem {hi : i ∈ L.δ} (hg : IsGeneric (L.hor hi) G) :
    insert i i ∈ (L.world hg).carrier :=
  subset_genericExtension _ hg.one_mem (insert_mem (trans L.mem hi) (trans L.mem hi))

/-- The canonical first-embedding presentation at this cut. -/
theorem presentAt {hi : i ∈ L.δ} {hg : IsGeneric (L.hor hi) G}
    {P : ForcingPoset (L.world hg).carrier} (h : L.Live G i P)
    (R : ForcedPosetData (L.world hg) P) :
    Tags P (target R) (insert i i) (first R) :=
  present R (succ_mem hg)
    (h.toStage.fresh (ZFSet.isOrdinal_succ (L.ord.mem hi)) (ZFSet.mem_insert i i))

/-- The next test identifies precisely the canonical presentation. -/
theorem next_test {hi : i ∈ L.δ} {hg : IsGeneric (L.hor hi) G}
    {P : ForcingPoset (L.world hg).carrier} (h : L.Live G i P)
    {R : ForcedPosetData (L.world hg) P} (hr : Uses L.recipe (L.patternsAt hg) R) :
    NextTest hg x ↔ x = record (presentAt h R).poset := by
  unfold NextTest
  rw [h.code, val_check (L.empty hg), val_check (L.empty hg)]
  exact next_iff hr (succ_mem hg)
    (h.toStage.fresh (ZFSet.isOrdinal_succ (L.ord.mem hi)) (ZFSet.mem_insert i i))

/-- Existence in every extension is all that the maximum principle requires. -/
theorem Valid.next {hi : i ∈ L.δ} (h : L.Valid hi) (hg : IsGeneric (L.hor hi) G) :
    ∃ x ∈ (L.world hg).carrier, NextTest hg x := by
  obtain ⟨P, hv⟩ := h _ hg
  obtain ⟨R, hr⟩ := L.total.uses (P := P) hv.top (L.patternsAt hg)
  exact ⟨_, record_mem (presentAt hv R).poset, (next_test hv hr).mpr rfl⟩

/-- Already in the current universe, the successor code names the intended
two-step order, and all earlier embeddings are complete. -/
theorem Valid.successor {hi : i ∈ L.δ} (hv : L.Valid hi) {hg : IsGeneric (L.hor hi) G}
    {P : ForcingPoset (L.world hg).carrier} (h : L.Live G i P)
    {R : ForcedPosetData (L.world hg) P} (hr : Uses L.recipe (L.patternsAt hg) R) :
    L.Live G (insert i i) (presentAt h R).poset := by
  have ho := ZFSet.isOrdinal_succ (L.ord.mem hi)
  have hl := ZFSet.mem_insert i i
  have hm := trans L.mem hi
  have hc := CaptureStages.cut R (succ_mem hg) (h.toStage.fresh ho hl) h.normal
  refine ⟨h.toStage.successor R (succ_mem hg) ho hl, ?_, ?_⟩
  · exact (L.next_code hi).value (atCut_mem L.recipe L.horizontal L.patterns (insert_mem hm hm))
      (L.name hi) (check_name (L.top hi) (record_mem _)) (check_name (L.top hi) (insert_mem hm hm))
      (fun _ hg ↦ hv.next hg) hg fun _ _ ↦ (next_test h hr).mp
  intro j hj
  rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
  · exact ⟨_, h.code, hc⟩
  obtain ⟨_, he, hc'⟩ := h.before _ hj
  exact ⟨_, he, hc'.trans hc⟩

/-- The next order is carried unchanged through the next horizontal forcing. -/
theorem Valid.advance {hi : i ∈ L.δ} (h : L.Valid hi) (hj : insert i i ∈ L.δ) : L.Valid hj := by
  intro G hg
  have c := L.cut hi hj ((L.ord.mem hj).subset_of_mem (ZFSet.mem_insert i i))
  have hg' := c.generic hg
  obtain ⟨P, hp⟩ := h _ hg'
  obtain ⟨R, hr⟩ := L.total.uses (P := P) hp.top (L.patternsAt hg')
  refine ⟨_, (h.successor hp hr).transfer (W := (L.world hg).carrier)
    (c.extension _) ?_⟩
  intro j hji
  rcases ZFSet.mem_insert_iff.mp hji with rfl | hji
  · exact (CaptureStages.lift c ((L.next_code hi).name (L.code_mem hj))).2
  have hj' := L.ord.mem_trans hji hj
  have hs := ((L.ord.mem hj').subset_iff_eq_or_mem (L.ord.mem hi)).mpr (ZFSet.mem_insert_iff.mp hji)
  rw [← L.value hj' hi hs (part (L.hor hi) G), (L.cut hj' hi hs).part_part,
    L.value hj' hj ((L.ord.mem hj).subset_of_mem hji)]

end Layout

end TopologyByExample.Forcing.CaptureMixed
