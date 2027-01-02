/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.FanTopology
public import TopologyByExample.Forcing.Logic.ClopenFamily

/-!
# Clopen branches and isolated tips

The complement of a branch can omit that branch at infinity.
Removing a single tip also removes only one point around its centre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology

namespace Fan

open scoped SetNotation

variable {M : MembershipModel.{u}}
variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]
variable {w A E D x y p q U V S T : M.Domain}


theorem branch_open (hw : M.Naturals w) (he : E ∈ A) : branch A E ∈ opens w A := by
  refine mem_opens.mpr ⟨subset_trans (branch_sub A E) (total_sub A), ?_, ?_⟩
  · exact fun hc => (ne_empty (branch_sub A E _ hc) rfl).elim
  intro D _ hc
  obtain rfl := ((mem_branch he).mp hc).unique (centre_on D)
  exact CofiniteOn.of_all hw fun _ hx => (mem_branch he).mpr (tip_on hx)

theorem branch_complement (hw : M.Naturals w) (he : E ∈ A) :
    carrier A \ branch A E ∈ opens w A := by
  refine mem_opens.mpr ⟨fun _ h => (mem_diff.mp h).1, ?_, ?_⟩
  · intro _
    refine CofiniteOn.except hw he fun D hd h p hp => mem_diff.mpr ⟨hp.in_carrier hd, ?_⟩
    exact fun k => h (hp.unique ((mem_branch he).mp k))
  · intro D hd hc
    have ne : D ≠ E := by
      rintro rfl
      exact (mem_diff.mp hc).2 ((mem_branch he).mpr (centre_on _))
    refine CofiniteOn.of_all hw fun _ hx => mem_diff.mpr ⟨(tip_on hx).in_carrier hd, ?_⟩
    exact fun k => ne ((tip_on hx).unique ((mem_branch he).mp k))

theorem tip_open (w : M.Domain) (he : E ∈ A) (hx : x ∈ E) :
    ({tip E x} : M.Domain) ∈ opens w A := by
  refine mem_opens.mpr ⟨?_, ?_, ?_⟩
  · intro p hp
    obtain rfl := (M.mem_single _ _).mp hp
    exact (tip_on hx).in_carrier he
  · exact fun h => ((tip_on hx).ne_empty ((M.mem_single _ _).mp h).symm).elim
  · exact fun _ _ h => (tip_ne_centre ((M.mem_single _ _).mp h).symm).elim

theorem tip_complement (hw : M.Naturals w) (he : E ∈ A) (hx : x ∈ E) :
    carrier A \ {tip E x} ∈ opens w A := by
  refine mem_opens.mpr ⟨fun _ h => (mem_diff.mp h).1, ?_, ?_⟩
  · intro _
    refine CofiniteOn.except hw he fun D hd ne p hp => mem_diff.mpr ⟨hp.in_carrier hd, ?_⟩
    intro k
    obtain rfl := (M.mem_single _ _).mp k
    exact ne (hp.unique (tip_on hx))
  · intro D hd _
    by_cases e : D = E
    · subst D
      refine CofiniteOn.except hw hx fun y hy ne => mem_diff.mpr ⟨(tip_on hy).in_carrier hd, ?_⟩
      exact fun k => ne (tip_inj.mp ((M.mem_single _ _).mp k)).2
    · refine CofiniteOn.of_all hw fun y hy => mem_diff.mpr ⟨(tip_on hy).in_carrier hd, ?_⟩
      exact fun k => e (tip_inj.mp ((M.mem_single _ _).mp k)).1

/-- The two kinds of basic clopen sets. -/
abbrev Basic (A U : M.Domain) : Prop :=
  ∃ E ∈ A, U = branch A E ∨ ∃ x ∈ E, U = M.single (tip E x)

theorem Basic.clopen (h : Basic A U) (hw : M.Naturals w) :
    U ∈ opens w A ∧ Closed M (carrier A) (opens w A) U := by
  obtain ⟨E, he, rfl | ⟨x, hx, rfl⟩⟩ := h
  · exact ⟨branch_open hw he, _, branch_complement hw he, fun _ => mem_diff⟩
  · exact ⟨tip_open w he hx, _, tip_complement hw he hx, fun _ => mem_diff⟩

end Fan

end Topology

end TopologyByExample.Forcing.MembershipModel
