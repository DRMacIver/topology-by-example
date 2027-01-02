/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.FanPoints
public import TopologyByExample.Forcing.Logic.Cofinite

/-!
# The internal topology on a compact fan

Neighbourhoods of infinity contain almost every branch. Neighbourhoods
of a centre contain almost every tip on its branch. Isolated points
impose no condition.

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

/-- The two neighbourhood requirements. -/
abbrev Near (w A U : M.Domain) : Prop :=
  (M.empty ∈ U → CofiniteOn M w A fun E => ∀ p, On E p → p ∈ U) ∧
  ∀ E ∈ A, centre E ∈ U → CofiniteOn M w E fun x => tip E x ∈ U

/-- Open subsets of the fan under the local neighbourhood conditions. -/
def opens (w A : M.Domain) : M.Domain := M.cut (M.power (carrier A)) (Near w A)

theorem mem_opens : U ∈ opens w A ↔ U ⊆ carrier A ∧ Near w A U :=
  mem_cut.trans (and_congr mem_power Iff.rfl)

theorem topology (hw : M.Naturals w) (A : M.Domain) :
    IsTopology M (carrier A) (opens w A) := by
  refine ⟨fun _ hu => (mem_opens.mp hu).1, ?_, ?_, ?_⟩
  · refine mem_opens.mpr ⟨subset_refl _, ?_, ?_⟩
    · exact fun _ => CofiniteOn.of_all hw fun _ he _ h => h.in_carrier he
    · exact fun _ he _ => CofiniteOn.of_all hw fun _ hx => (tip_on hx).in_carrier he
  · intro U hu V hv
    obtain ⟨hs, h, k⟩ := mem_opens.mp hu
    obtain ⟨_, h', k'⟩ := mem_opens.mp hv
    refine ⟨U ∩ V, mem_opens.mpr ⟨fun _ hx => hs _ (mem_meet.mp hx).1, ?_, ?_⟩,
      fun _ => mem_meet⟩
    · intro ho
      obtain ⟨a, b⟩ := mem_meet.mp ho
      exact ((h a).and (h' b) hw).mono fun _ _ e _ hp =>
        mem_meet.mpr ⟨e.1 _ hp, e.2 _ hp⟩
    · intro E he hc
      obtain ⟨a, b⟩ := mem_meet.mp hc
      exact ((k E he a).and (k' E he b) hw).mono fun _ _ => mem_meet.mpr
  · intro D hd
    refine ⟨M.sUnion D, mem_opens.mpr ⟨?_, ?_, ?_⟩, fun _ => mem_sUnion⟩
    · intro p hp
      obtain ⟨U, hu, h⟩ := mem_sUnion.mp hp
      exact (mem_opens.mp (hd U hu)).1 p h
    · intro ho
      obtain ⟨U, hu, h⟩ := mem_sUnion.mp ho
      exact ((mem_opens.mp (hd U hu)).2.1 h).mono fun _ _ e _ hp =>
        mem_sUnion.mpr ⟨U, hu, e _ hp⟩
    · intro E he hc
      obtain ⟨U, hu, h⟩ := mem_sUnion.mp hc
      exact ((mem_opens.mp (hd U hu)).2.2 E he h).mono fun _ _ h =>
        mem_sUnion.mpr ⟨U, hu, h⟩

end Fan

end Topology

end TopologyByExample.Forcing.MembershipModel
