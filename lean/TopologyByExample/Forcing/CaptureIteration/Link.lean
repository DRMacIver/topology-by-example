/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureIteration.Last
public import TopologyByExample.Forcing.CaptureIteration.Construct

/-!
# Interpreting a successor condition

The last entry is a name for a tree in the extension by the prefix.
When that coordinate is absent the value is the full tree.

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

variable {G H : Set ZFSet.{u}}

/-- The successor segment ending with a specified coordinate. -/
theorem Iter.through (I : C.Iter f i) (j : ZFSet.{u}) (hj : j ∈ i) :
    C.Iter f (insert j j) :=
  I.initial (insert_mem (trans I.mem hj) (trans I.mem hj)) (ZFSet.isOrdinal_succ (I.ord.mem hj))
    fun _ h ↦ (ZFSet.mem_insert_iff.mp h).elim (fun he ↦ he ▸ hj)
      (fun hx ↦ I.ord.isTransitive j hj hx)

/-- The scheduled requests hold through each individual coordinate. -/
theorem Built.through {C : Plan M.carrier} (B : C.Built R Z d f i) (j : ZFSet.{u}) (hj : j ∈ i) :
    C.Built R Z d f (insert j j) :=
  B.initial (B.iter.through j hj).mem (B.iter.through j hj).ord
    fun _ h ↦ (ZFSet.mem_insert_iff.mp h).elim (fun he ↦ he ▸ hj)
      (fun hx ↦ B.iter.ord.isTransitive j hj hx)

/-- The data needed for reading the last entry. -/
structure Link (I : C.Iter f (insert j j)) (m U X : ZFSet.{u}) : Prop where
  table : Table I.prev.poset m U X wide
  eq : apply f j = row M.carrier I.prev.poset.P I.prev.poset.le X wide

/-- Extract the data at the final coordinate. -/
theorem Built.link {C : Plan M.carrier} (B : C.Built R Z d f (insert j j)) :
    ∃ m U X, R.Serves B.iter.prev.poset Z d j U ∧ Link B.iter m U X := by
  obtain ⟨m, U, X, h, L, he⟩ := B.next j (ZFSet.mem_insert _ _)
  exact ⟨m, U, X, h, L, he⟩

/-- Read the final tree name, with the full tree as default. -/
def lastTree (G : Set ZFSet.{u}) (X j p : ZFSet.{u}) : ZFSet.{u} := by
  classical
  exact if j ∈ dom p then val G (apply X (apply p j)) else finSeqs ZFSet.omega

/-- Reading a supported coordinate. -/
theorem lastTree_of_mem (h : j ∈ dom p) :
    lastTree G X j p = val G (apply X (apply p j)) := by rw [lastTree, ite_eq_left h]

/-- Reading an absent coordinate. -/
theorem lastTree_of_notMem (h : j ∉ dom p) :
    lastTree G X j p = finSeqs ZFSet.omega := by rw [lastTree, ite_eq_right h]

/-- Reading an explicitly given last entry. -/
theorem lastTree_push (hp : C.Valid j p) (hj : j ∈ C.κ) (he : e ∈ entries M.carrier wide) :
    lastTree G X j (push j p e) = val G (apply X e) := by
  rw [lastTree_of_mem push_dom, push_apply hp hj he]

namespace Link

variable {I : C.Iter f (insert j j)} (L : Link I m U X)

/-- The system of filters in the extension by the prefix. -/
abbrev system (hG : IsGeneric I.prev.poset G) := L.table.fan.system hG

/-- The order remaining at a successor over a prefix generic. -/
abbrev remaining (I : C.Iter f (insert j j)) (hG : IsGeneric I.prev.poset G) :=
  I.quotient I.prev hG

/-- Each successor condition gives a tree condition in every prefix extension. -/
theorem tree_mem (hG : IsGeneric I.prev.poset G) (hp : C.Valid (insert j j) p) :
    lastTree G X j p ∈ (L.system hG).poset.P := by
  by_cases h : j ∈ dom p
  · rw [lastTree_of_mem h]
    exact L.table.condition hG (hp.entry h)
  rw [lastTree_of_notMem h]
  exact (L.system hG).poset.one_mem_P

include L

/-- Evaluate a forced comparison at a prefix generic. -/
theorem test_of_mem (hG : IsGeneric I.prev.poset G) (hp : p ∈ G)
    (he : e ∈ entries M.carrier wide) (he' : e' ∈ entries M.carrier wide)
    (h : Test f j p e e') : val G (apply X e) ⊆ val G (apply X e') := by
  rw [Test, L.eq] at h
  exact (L.table.row_iff (hG.subset hp) he he').mp h G hG hp

/-- Obtain a prefix in the filter forcing an actual comparison. -/
theorem exists_test (hG : IsGeneric I.prev.poset G) (he : e ∈ entries M.carrier wide)
    (he' : e' ∈ entries M.carrier wide) (h : val G (apply X e) ⊆ val G (apply X e')) :
    ∃ p ∈ G, Test f j p e e' := by
  obtain ⟨p, hp, ht⟩ := (L.table.row_truth hG he he').mp h
  exact ⟨p, hp, by rw [Test, L.eq]; exact ht⟩

/-- A comparison in the remaining order implies inclusion of the actual trees. -/
theorem mono (hG : IsGeneric I.prev.poset G) (h : (remaining I hG).Le p q) :
    (L.system hG).poset.Le (lastTree G X j p) (lastTree G X j q) := by
  obtain ⟨hp, hq, hl⟩ := (I.quotient_le I.prev hG).mp h
  obtain ⟨hp, hp'⟩ := (I.mem_quotient I.prev hG).mp hp
  have hq := ((I.mem_quotient I.prev hG).mp hq).1
  refine (L.system hG).le_iff.mpr ⟨L.tree_mem hG hp, L.tree_mem hG hq, ?_⟩
  by_cases hj : j ∈ dom q
  · obtain ⟨hj', ht⟩ := ((I.last_iff hp hq).mp hl).2 hj
    rw [lastTree_of_mem hj', lastTree_of_mem hj]
    exact L.test_of_mem hG hp' (hp.entry hj') (hq.entry hj) ht
  rw [lastTree_of_notMem hj]
  exact ((L.system hG).mem_poset.mp (L.tree_mem hG hp)).1.2.1

end Link

end Plan

end TopologyByExample.Forcing.CaptureIteration
