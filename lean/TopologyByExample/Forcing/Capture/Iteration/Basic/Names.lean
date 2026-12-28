/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Mix
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Nice
public import TopologyByExample.Forcing.Capture.Iteration.Basic.TreeTest
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.Sequence.Subtrees

/-!
# Names for conditions at a fixed stem

The cone on the stem supplies a default name. Given two names valid at
the same stem, we take an intersection in each extension and return to
a nice name for it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
variable {s U a b : ZFSet.{u}}

/-- The intersection test on three names. -/
def intersectionTest : Requirement.{u} where
  test := fun V _ A B C _ ↦ ∀ x ∈ V, x ∈ A ↔ x ∈ B ∧ x ∈ C
  uniform := by uform

/-- There is a name for the intersection of the interpretations of two names. -/
theorem name_intersection (ha : Name P a) (hb : Name P b) :
    ∃ c, Name P c ∧ ∀ G, IsGeneric P G → val G c = val G a ∩ val G b := by
  obtain ⟨c, hc, hv⟩ := intersectionTest.maximum ha hb hb fun G hG ↦
    ⟨_, inter_mem (ha.value hG) (hb.value hG), fun _ _ ↦ ZFSet.mem_inter⟩
  refine ⟨c, hc, fun G hG ↦ ?_⟩
  rw [eq_iff_forall_mem (hc.value hG) (inter_mem (ha.value hG) (hb.value hG))]
  exact fun x hx ↦ (hv G hG x hx).trans ZFSet.mem_inter.symm

namespace FanName

variable (H : FanName P U)
include H

/-- A nice name for the full cone works in every generic extension. -/
theorem cone (ho : P.one = ∅) (hs : s ∈ finSeqs ZFSet.omega) :
    ∃ a ∈ laverNiceB M.carrier P.P P.le, Good M.carrier P.P P.le U s a := by
  have hS := finSeqs_mem_of_mem (omega_mem (M := M.carrier))
  have hm := subtreeAt_mem hS (trans hS hs)
  refine ⟨_, nice_check ho hm (subtreeAt_subset),
    (good_iff ho H hs (check_name ho hm)).mpr fun G hG ↦ ?_⟩
  rw [val_check (show (∅ : ZFSet.{u}) ∈ G from ho ▸ hG.one_mem)]
  let F := H.system hG
  obtain ⟨hl, ht⟩ := F.stem_full.cone F.poset.one_mem_P hs (ZFSet.empty_subset s)
  exact ⟨hl.mem_left, ht⟩

/-- Replace a globally valid tree name by a nice name with the same interpretations. -/
theorem normalize (ho : P.one = ∅) (hs : s ∈ finSeqs ZFSet.omega) (ha : Name P a)
    (h : ∀ G, ∀ hG : IsGeneric P G, val G a ∈ (H.system hG).poset.P ∧
      (H.system hG).Stem (val G a) s) :
    ∃ b ∈ laverNiceB M.carrier P.P P.le, Good M.carrier P.P P.le U s b ∧
      ∀ G, IsGeneric P G → val G b = val G a := by
  obtain ⟨b, hb, hv⟩ := nice_equivalent ho ha
    fun G hG ↦ ((H.system hG).mem_poset.mp (h G hG).1).1.2.1
  refine ⟨b, hb, (good_iff ho H hs (nice_name ho hb)).mpr fun G hG ↦ ?_, hv⟩
  rw [hv G hG]
  exact h G hG

/-- Intersect two nice names at a fixed stem, uniformly in the extension. -/
theorem inter (ho : P.one = ∅) (hs : s ∈ finSeqs ZFSet.omega) (ha : Name P a) (hb : Name P b)
    (hga : Good M.carrier P.P P.le U s a) (hgb : Good M.carrier P.P P.le U s b) :
    ∃ c ∈ laverNiceB M.carrier P.P P.le, Good M.carrier P.P P.le U s c ∧
      ∀ G, IsGeneric P G → val G c = val G a ∩ val G b := by
  obtain ⟨c, hc, he⟩ := name_intersection ha hb
  have h (G) (hG : IsGeneric P G) : val G c ∈ (H.system hG).poset.P ∧
      (H.system hG).Stem (val G c) s := by
    obtain ⟨ha', hsa⟩ := (good_iff ho H hs ha).mp hga G hG
    obtain ⟨hb', hsb⟩ := (good_iff ho H hs hb).mp hgb G hG
    rw [he G hG]
    exact hsa.inter ha' hsb hb'
  obtain ⟨d, hd, hgd, hv⟩ := H.normalize ho hs hc h
  exact ⟨d, hd, hgd, fun G hG ↦ (hv G hG).trans (he G hG)⟩

end FanName

end TopologyByExample.Forcing.CaptureIteration
