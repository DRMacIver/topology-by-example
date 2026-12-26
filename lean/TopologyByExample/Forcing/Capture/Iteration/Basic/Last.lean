/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Push
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Tail

/-!
# Comparison at successor cuts

A successor condition need not explicitly carry a final entry. When
one is present we isolate the additional test for extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool} {C : Plan V wide}
variable {i j k f g p q r e e' e'' n ξ η : ZFSet.{u}}

/-- Every cut is a subset of its successor. -/
theorem sub_succ (j : ZFSet.{u}) : j ⊆ insert j j := fun _ h ↦ ZFSet.mem_insert_of_mem _ h

namespace Iter

variable (I : C.Iter f (insert j j))
include I

/-- The immediate prefix of a successor iteration. -/
abbrev prev : C.Iter f j := I.stage j (ZFSet.mem_insert _ _)

/-- The final coordinate is a coordinate in the plan. -/
theorem last_mem : j ∈ C.κ := I.sub (ZFSet.mem_insert _ _)

/-- A successor comparison is a prefix comparison and a final test. -/
theorem last_iff (hp : C.Valid (insert j j) p) (hq : C.Valid (insert j j) q) :
    I.poset.Le p q ↔ I.prev.poset.Le (restrict p j) (restrict q j) ∧
      (j ∈ dom q → j ∈ dom p ∧ Test f j (restrict p j) (apply p j) (apply q j)) := by
  constructor
  · intro h
    have he := (I.le_iff.mp h).2.2
    exact ⟨I.cut_le I.prev h, fun hj ↦ ⟨he.1 hj, he.2 j hj⟩⟩
  rintro ⟨hl, h⟩
  have he := (I.prev.le_iff.mp hl).2.2
  have hdom : dom q ⊆ dom p := by
    intro k hk
    rcases ZFSet.mem_insert_iff.mp (hq.bound hk) with rfl | hkj
    · exact (h hk).1
    have hqk : k ∈ dom (restrict q j) := by
      rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hk, hkj⟩
    have hpk := he.1 hqk
    rw [dom_restrict] at hpk
    exact (ZFSet.mem_inter.mp hpk).1
  refine I.le_iff.mpr ⟨hp, hq, hdom, ?_⟩
  intro k hk
  rcases ZFSet.mem_insert_iff.mp (hq.bound hk) with rfl | hkj
  · exact (h hk).2
  have h' := he.2 k (by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hk, hkj⟩)
  rw [restrict_twice (I.prev.ord.isTransitive k hkj), apply_restrict hp.fn (hdom hk) hkj,
    apply_restrict hq.fn hk hkj] at h'
  exact h'

/-- Test a specified entry against an arbitrary successor condition. -/
theorem push_iff (hp : C.Valid j p) (he : e ∈ entries V wide) (hq : C.Valid (insert j j) q) :
    I.poset.Le (push j p e) q ↔ I.prev.poset.Le p (restrict q j) ∧
      (j ∈ dom q → Test f j p e (apply q j)) := by
  rw [I.last_iff (hp.push I.last_mem he) hq, push_cut hp, push_apply hp I.last_mem he]
  exact and_congr_right fun _ ↦ forall_congr' fun _ ↦
    ⟨And.right, fun h ↦ ⟨push_dom, h⟩⟩

/-- The comparison of two successor conditions with specified entries. -/
theorem push_push_iff (hp : C.Valid j p) (he : e ∈ entries V wide)
    (hq : C.Valid j q) (he' : e' ∈ entries V wide) :
    I.poset.Le (push j p e) (push j q e') ↔ I.prev.poset.Le p q ∧ Test f j p e e' := by
  rw [I.push_iff hp he (hq.push I.last_mem he'), push_cut hq, push_apply hq I.last_mem he']
  exact and_congr_right fun _ ↦ ⟨fun h ↦ h push_dom, fun h _ ↦ h⟩

/-- Reassemble a condition whose final entry is present. -/
theorem push_restrict (hp : C.Valid (insert j j) p) (hj : j ∈ dom p) :
    push j (restrict p j) (apply p j) = p := by
  ext z
  rw [push, ZFSet.mem_union, ZFSet.mem_singleton]
  constructor
  · exact fun h ↦ h.elim (fun h ↦ (mem_restrict.mp h).1) fun h ↦ h ▸ pair_apply_mem hp.fn hj
  intro hz
  obtain ⟨k, a, rfl⟩ := hp.fn.1 _ hz
  rcases ZFSet.mem_insert_iff.mp (hp.bound (mem_dom.mpr ⟨_, hz⟩)) with rfl | hk
  · exact .inr (ZFSet.pair_inj.mpr ⟨rfl, (apply_eq_of_mem hp.fn hz).symm⟩)
  exact .inl (pair_mem_restrict.mpr ⟨hz, hk⟩)

end Iter

end Plan

end TopologyByExample.Forcing.CaptureIteration
