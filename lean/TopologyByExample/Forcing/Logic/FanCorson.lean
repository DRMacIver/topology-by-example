/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.FanClopen

/-!
# A point-finite Corson family for the fan

A point can belong to at most two basic clopens, its branch and
its singleton. This uniform finite bound also works if there is no
well-ordering of the family of branches.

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


/-- Basic open sets used in the separating family. -/
def basics (w A : M.Domain) : M.Domain :=
  M.cut (opens w A) (Basic A) (by set_definable unfolding branch)

theorem mem_basics (hw : M.Naturals w) : U ∈ basics w A ↔ Basic A U :=
  mem_cut.trans ⟨And.right, fun h => ⟨(h.clopen hw).1, h⟩⟩

theorem Basic.sub (h : Basic A U) : U ⊆ total A := by
  obtain ⟨E, he, rfl | ⟨x, hx, rfl⟩⟩ := h
  · exact branch_sub A E
  intro p hp
  obtain rfl := (M.mem_single _ _).mp hp
  exact (tip_on hx).mem he

theorem Basic.at_point (h : Basic A U) (hp : On E p) (hu : p ∈ U) :
    U = branch A E ∨ U = M.single p := by
  obtain ⟨D, hd, rfl | ⟨x, _, rfl⟩⟩ := h
  · obtain rfl := hp.unique ((mem_branch hd).mp hu)
    exact .inl rfl
  · obtain rfl := (M.mem_single _ _).mp hu
    exact .inr rfl

theorem pointFinite (hw : M.Naturals w) (A : M.Domain) :
    PointFinite M w (carrier A) (basics w A) := by
  intro p hp
  let D := M.cut (basics w A) fun U => p ∈ U
  have e (U) : U ∈ D ↔ U ∈ basics w A ∧ p ∈ U := mem_cut
  refine ⟨D, ⟨fun _ h => ((e _).mp h).1, ?_⟩, fun _ hu k => (e _).mpr ⟨hu, k⟩⟩
  rcases mem_carrier.mp hp with rfl | h
  · apply Finite.zero hw
    intro U hu
    obtain ⟨hu', k⟩ := (e _).mp hu
    exact ne_empty (((mem_basics hw).mp hu').sub _ k) rfl
  obtain ⟨E, _, he⟩ := mem_total.mp h
  apply ((Finite.single hw (M.single p)).insert hw (branch A E)).subset
  intro U hu
  obtain ⟨hu', k⟩ := (e _).mp hu
  exact mem_insert.mpr ((((mem_basics hw).mp hu').at_point he k).imp_right
    (M.mem_single _ _).mpr)

theorem basic_separates (hp : p ∈ carrier A) (hq : q ∈ carrier A) (hne : p ≠ q) :
    ∃ U, Basic A U ∧ (p ∈ U ∧ q ∉ U ∨ q ∈ U ∧ p ∉ U) := by
  rcases mem_carrier.mp hp with rfl | hp
  · obtain ⟨E, he, e⟩ := mem_total.mp ((mem_carrier.mp hq).resolve_left (Ne.symm hne))
    exact ⟨_, ⟨E, he, .inl rfl⟩, .inr ⟨(mem_branch he).mpr e,
      fun h => ((mem_branch he).mp h).ne_empty rfl⟩⟩
  obtain ⟨E, he, e⟩ := mem_total.mp hp
  by_cases h : On E q
  · rcases e with rfl | ⟨x, hx, rfl⟩
    · rcases h with rfl | ⟨y, hy, rfl⟩
      · exact (hne rfl).elim
      · exact ⟨_, ⟨E, he, .inr ⟨y, hy, rfl⟩⟩, .inr
          ⟨(M.mem_single _ _).mpr rfl, fun k => hne ((M.mem_single _ _).mp k)⟩⟩
    · exact ⟨_, ⟨E, he, .inr ⟨x, hx, rfl⟩⟩, .inl
        ⟨(M.mem_single _ _).mpr rfl, fun k => hne ((M.mem_single _ _).mp k).symm⟩⟩
  · exact ⟨_, ⟨E, he, .inl rfl⟩, .inl
      ⟨(mem_branch he).mpr e, fun k => h ((mem_branch he).mp k)⟩⟩

theorem clopens (hw : M.Naturals w) (A : M.Domain) :
    ClopenFamily M (carrier A) (opens w A) (basics w A) := by
  refine ⟨fun _ hu => ((mem_basics hw).mp hu).clopen hw, fun _ hp _ hq e => ?_⟩
  obtain ⟨U, hu, h⟩ := basic_separates hp hq e
  exact ⟨U, (mem_basics hw).mpr hu, h⟩

theorem hausdorff (hw : M.Naturals w) (A : M.Domain) : Hausdorff M (carrier A) (opens w A) :=
  (clopens hw A).hausdorff

theorem corson (hw : M.Naturals w) (A : M.Domain) :
    HasCorsonFamily M w (carrier A) (opens w A) :=
  (clopens hw A).corson hw (topology hw A) (pointFinite hw A)

end Fan

end Topology

end TopologyByExample.Forcing.MembershipModel
