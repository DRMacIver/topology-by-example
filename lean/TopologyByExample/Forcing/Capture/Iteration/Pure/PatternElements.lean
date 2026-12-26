/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.PatternTruth
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Slice
public import TopologyByExample.Forcing.Capture.Frame.Events.GraphCodes

/-!
# Reading one variable at an assigned pattern

Choose a deciding antichain for the domain of the graph. A pattern spanning
that antichain makes the corresponding slice a total graph. Its value agrees
with the direct interpretation on the product of the prefix generic and
the old subpatterns of the assignment, whether or not the pair is generic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan

open TransitiveModel CaptureEvents CapturePatterns ForcingPoset.ElementName

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i f s y T E t : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The old subpatterns of an assignment form a filter, including for the
countable alphabet. -/
theorem Pattern.follows_filter (hs : C.Pattern i s) (hi : i ∈ M.carrier) :
    IsFilter (C.sys.tail hi) (C.follows i s) where
  subset := by rintro _ h; exact h.1
  one_mem := ⟨(C.sys.tail hi).one_mem_P, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  upward := by
    rintro _ _ hp hq hl
    exact ⟨hq, fun _ h ↦ hp.2 ((System.le_iff.mp hl).2.2 h)⟩
  directed := by
    rintro p q ⟨hp, hps⟩ ⟨hq, hqs⟩
    have hr : p ∪ q ∈ (C.sys.tail hi).P := by
      obtain ⟨hp', hd⟩ := System.mem_poset.mp (show p ∈ (C.sys.tail hi).P from hp)
      obtain ⟨hq', he⟩ := System.mem_poset.mp (show q ∈ (C.sys.tail hi).P from hq)
      have ha : Agree p q := fun x z w hx hz ↦ hs.fn.2 x z w (hps hx) (hqs hz)
      refine System.mem_poset.mpr ⟨C.sys.union hp' hq' ha, ?_⟩
      intro x hx
      obtain ⟨z, hz⟩ := mem_dom.mp hx
      exact (ZFSet.mem_union.mp hz).elim (fun h ↦ hd (mem_dom.mpr ⟨z, h⟩))
        fun h ↦ he (mem_dom.mpr ⟨z, h⟩)
    refine ⟨_, ⟨hr, fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ hps h)
      (fun h ↦ hqs h)⟩, ?_, ?_⟩
    · exact System.le_iff.mpr ⟨hr, hp, fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩
    exact System.le_iff.mpr ⟨hr, hq, fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩

/-- The row with this suffix gives an answer densely in the prefix. -/
def TotalSlice (P R T E y : ZFSet.{u}) :=
  ∀ p ∈ P, ∃ q ∈ P, ZFSet.pair q p ∈ R ∧ ∃ t ∈ T, At E (ZFSet.pair q y) t

namespace Iter

variable (I : C.Iter f i)

/-- A single old subpattern suffices to read a variable in any generic prefix. -/
theorem total_slice (hs : C.Pattern i s) (hc : C.Sound f i) (hE : Graph I.augmented T E) :
    ∃ y ∈ C.tails i, y ⊆ s ∧ TotalSlice I.poset.P I.poset.le T E y := by
  have hd := dom_mem hE.1.mem
  have hsub : dom E ⊆ I.augmented.P := by
    intro p hp
    obtain ⟨t, ht⟩ := mem_dom.mp hp
    exact (hE.1.parts ht).1
  obtain ⟨A, ha, hs', hm⟩ := exists_max_antichain_in_subset I.augmented hd hsub
  obtain ⟨hA, hant⟩ := (mem_antichainsIn I.augmented).mp ha
  have D : I.Decision (ZFSet.prod (dom E) {∅}) ∅ A := by
    refine ⟨hA, ⟨hant, ?_⟩, fun _ hp ↦ .inl
      (ZFSet.pair_mem_prod.mpr ⟨hs' hp, ZFSet.mem_singleton.mpr rfl⟩)⟩
    intro p hp
    obtain ⟨q, -, hqp, t, -, hq⟩ := hE.2.1 p hp
    obtain ⟨r, hr, u, hu, huq, hur⟩ := hm _ (mem_dom.mpr ⟨t, hq⟩)
    exact ⟨r, hr, u, hu, huq.trans hqp, hur⟩
  obtain ⟨y, hy, hys, hspan⟩ := hs.spans D hc
  refine ⟨y, hy, hys, fun p hp ↦ ?_⟩
  obtain ⟨q, hq, hqp, u, -, w, hw, ha, hw', hqu⟩ := D.predense hy hspan hp
  obtain ⟨t, ht⟩ := mem_dom.mp (hs' ha)
  exact ⟨q, hq, hqp, t, (hE.1.parts ht).2, hE.1.down
    (prodPoset_le_iff.mpr ⟨hqu, System.le_iff.mpr ⟨hy, hw, hw'⟩⟩) ht⟩

/-- Slicing a single-valued graph preserves functionality. -/
theorem graph_slice (ht : T ∈ M.carrier) (hE : Graph I.augmented T E)
    (hy : y ∈ C.tails i) (hd : TotalSlice I.poset.P I.poset.le T E y) :
    Graph I.poset T (I.slice y T E) := by
  refine ⟨I.slice_code hy ht hE.1, ?_, ?_⟩
  · intro p hp
    obtain ⟨q, hq, hqp, t, ht, ha⟩ := hd p hp
    exact ⟨_, hq, hqp, _, ht, I.at_slice.mpr ⟨hq, ht, ha⟩⟩
  intro p hp t ht u hu ha hb
  exact hE.2.2 _ (ZFSet.pair_mem_prod.mpr ⟨hp, hy⟩) _ ht _ hu
    (I.at_slice.mp ha).2.2 (I.at_slice.mp hb).2.2

/-- Any total slice along the pattern has the direct interpretation on the product. -/
theorem happens_slice (hs : C.Pattern i s) (hg : IsGeneric I.poset G)
    (ht : T ∈ M.carrier) (hE : Graph I.augmented T E) (hy : y ∈ C.tails i) (hys : y ⊆ s)
    (hd : TotalSlice I.poset.P I.poset.le T E y) :
    Happens (I.slice y T E) G t ↔ Happens E (joint G (C.follows i s)) t := by
  have sub {t} : Happens (I.slice y T E) G t → Happens E (joint G (C.follows i s)) t :=
    fun ⟨_, hp, ha⟩ ↦ ⟨_, mem_joint.mpr ⟨hp, hy, hys⟩, (I.at_slice.mp ha).2.2⟩
  refine ⟨sub, fun h ↦ ?_⟩
  obtain ⟨a, ha⟩ := (graph_iff ht).mp (I.graph_slice ht hE hy hd)
  have hv := (ha.iff ⟨G, hg⟩ _).mpr rfl
  obtain ⟨p, hp, hpt⟩ := h
  have hf := joint_filter hg.toIsFilter (hs.follows_filter I.mem)
  obtain ⟨q, hq, hqp, hqv⟩ := hE.1.meet hf hp (sub hv)
  exact (ha.iff ⟨G, hg⟩ _).mpr (hE.2.2 _ (hf.subset hq) _ (hE.1.parts hqv).2 _
    (hE.1.parts hpt).2 hqv (hE.1.down hqp hpt))

end Iter

end TopologyByExample.Forcing.CaptureIteration.Plan
