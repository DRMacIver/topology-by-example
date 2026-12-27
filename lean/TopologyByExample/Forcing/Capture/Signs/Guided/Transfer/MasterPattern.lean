/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Matches
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Pattern

/-!
# Matching a condition on designated coordinates

Given a partial assignment, the guide of a condition has only finitely
many disagreements with it. A cut past them permits one total generic
assignment extending the partial one, matching the remaining guides
of the condition and including its prescribed tail.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan

open TransitiveModel CapturePatterns

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i j f s t p w : ZFSet.{u}} {J : C.Iter f j} {D : ZFSet.{u} → Prop}

/-- The proper designated cuts cover the assigned coordinates before `j`. -/
structure CoversPattern (j t : ZFSet.{u}) (D : ZFSet.{u} → Prop) : Prop where
  start : ∃ i ∈ j, D i
  above : ∀ k ∈ dom t, k ∈ j → ∃ i ∈ j, D i ∧ k ∈ i

namespace CoversPattern

/-- At a limit, taking the successor of an assigned coordinate suffices. -/
theorem of_limit (h : ∃ i ∈ j, D i) (hl : ∀ k ∈ j, insert k k ∈ j)
    (hd : ∀ k ∈ dom t, k ∈ j → D (insert k k)) : CoversPattern j t D :=
  ⟨h, fun k hk hj ↦ ⟨_, hl k hj, hd k hk hj, ZFSet.mem_insert _ _⟩⟩

/-- Move the cut past the finite set of clashes. -/
theorem after (h : CoversPattern j t D) (ht : t ∈ patterns M.carrier C.κ C.B wide)
    (hp : p ∈ J.poset.P) :
    ∃ i ∈ j, D i ∧ Agree (restrict (guide p C.indices) (j \ i)) t := by
  have hv := J.mem_iff.mp hp
  have aux {F : Set ZFSet.{u}} (hf : F.Finite)
      (hs : F ⊆ clashes (guide p C.indices) t) :
      ∃ i ∈ j, D i ∧ ∀ k ∈ F, k ∈ i := by
    induction F, hf using Set.Finite.induction_on with
    | empty =>
      obtain ⟨i, hi, hd⟩ := h.start
      exact ⟨i, hi, hd, fun _ he ↦ he.elim⟩
    | @insert k F _ _ ih =>
      obtain ⟨m, n, hm, hn, -⟩ := hs (Set.mem_insert k _)
      obtain ⟨a, ha, hda, hk⟩ := h.above _ (mem_dom.mpr ⟨_, hn⟩)
        (hv.bound (hv.dom_eq ▸ mem_dom.mpr ⟨_, hm⟩))
      obtain ⟨b, hb, hdb, hf⟩ := ih fun _ he ↦ hs (Set.mem_insert_of_mem _ he)
      rcases (J.ord.mem ha).mem_or_subset (J.ord.mem hb) with hab | hba
      · exact ⟨b, hb, hdb, fun l hl ↦ (Set.mem_insert_iff.mp hl).elim
          (fun he ↦ he ▸ (J.ord.mem hb).isTransitive _ hab hk) (hf l)⟩
      exact ⟨a, ha, hda, fun l hl ↦ (Set.mem_insert_iff.mp hl).elim (fun he ↦ he ▸ hk)
        (fun e ↦ hba (hf _ e))⟩
  obtain ⟨i, hi, hd, hs⟩ := aux (C.sys.coherent hv.pattern ht) (fun _ he ↦ he)
  refine ⟨i, hi, hd, fun k m n hm hn ↦ ?_⟩
  obtain ⟨hm, hk⟩ := pair_mem_restrict.mp hm
  exact by_contra fun he ↦ (ZFSet.mem_sdiff.mp hk).2 (hs k ⟨m, n, hm, hn, he⟩)

end CoversPattern

/-- Every partial pattern extends to a generic assignment over the entire interval. -/
theorem Pattern.extend (ht : t ∈ patterns M.carrier C.κ C.B wide) :
    ∃ s, C.Pattern ∅ s ∧ t ⊆ s := by
  have h : t ∈ (C.sys.tail (empty_mem _)).P := mem_onSet.mpr
    ⟨ht, fun _ e ↦ ZFSet.mem_sdiff.mpr ⟨C.sys.dom_subset ht e, ZFSet.notMem_empty _⟩⟩
  obtain ⟨G, hg, hm⟩ := exists_generic M _ h
  exact ⟨_, pattern_of_generic hg, System.sub_total hg hm⟩

/-- Complete the two agreeing partial assignments together with a prescribed suffix. -/
theorem Pattern.matching (ht : t ∈ patterns M.carrier C.κ C.B wide) (hi : i ∈ j)
    (hp : p ∈ J.poset.P) (hw : w ∈ (C.sys.tail J.mem).P) (ha : Agree t w)
    (hm : Agree (restrict (guide p C.indices) (j \ i)) t) :
    ∃ s, C.Pattern ∅ s ∧ t ⊆ s ∧ w ⊆ s ∧ Matches i j s p C.indices := by
  have hr := C.sys.cut (sdiff_mem J.mem (trans J.mem hi)) (J.mem_iff.mp hp).pattern
  obtain ⟨hw, hd⟩ := mem_onSet.mp hw
  have h := C.sys.union hr (C.sys.union ht hw ha) (by
    intro k m n h₁ h₂
    rcases ZFSet.mem_union.mp h₂ with h | h
    · exact hm _ _ _ h₁ h
    exact (interval_disjoint k (pair_mem_restrict.mp h₁).2 (hd (mem_dom.mpr ⟨_, h⟩))).elim)
  obtain ⟨s, hs, hh⟩ := Pattern.extend (C := C) h
  exact ⟨s, hs, fun _ e ↦ hh (ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl e)))),
    fun _ e ↦ hh (ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr e)))),
    fun _ e ↦ hh (ZFSet.mem_union.mpr (.inl e))⟩

end TopologyByExample.Forcing.CaptureIteration.Plan
