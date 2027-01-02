/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.SwitchTheory
public import TopologyByExample.Forcing.Logic.Selectors

/-!
# Preserving Choice under a change of membership

An input family is reindexed by the same transposition. A definable
selector on that reindexed family transfers to the original problem.
This works in each direction, even when neither structure is regular.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}

namespace Switch

variable (s : Switch M)

variable [M.Has .pairing] [M.Has .union] [M.Has .separation]

theorem selects_iff : s.model.Selects ↔ M.Selects := by
  constructor
  · intro h a ha
    obtain ⟨b, hb⟩ := s.image a
    have he (x) : s.model.mem (s.turn x) (s.turn b) ↔ M.mem x a :=
      (s.mem_turn _ b).trans ((hb (s.turn x)).trans (by simp only [s.twice]))
    obtain ⟨F, hf, ht⟩ := h (s.turn b) fun x hx =>
      ha (s.turn x) ((hb x).mp ((s.mem_turn x b).mp hx))
    refine ⟨fun x y => F (s.turn x) y, ⟨(s.rel_iff.mp hf.definable).pre s.definable,
      fun x hx => hf.total _ ((he x).mpr hx),
      fun {x _ _} hx => hf.unique ((he x).mpr hx)⟩, ?_⟩
    exact fun x hx y hy => (s.mem_turn y x).mp (ht _ ((he x).mpr hx) y hy)
  · intro h a ha
    obtain ⟨b, hb⟩ := s.image (s.turn a)
    have he (x) : M.mem (s.turn x) b ↔ s.model.mem x a :=
      (hb (s.turn x)).trans (by simp only [s.twice])
    obtain ⟨F, hf, ht⟩ := h b fun x hx => by
      obtain ⟨y, hy⟩ := ha (s.turn x) ((hb x).mp hx)
      exact ⟨y, (s.mem_turn y x).mp hy⟩
    refine ⟨fun x y => F (s.turn x) y, ⟨s.rel_iff.mpr (hf.definable.pre s.definable),
      fun x hx => hf.total _ ((he x).mpr hx),
      fun {x _ _} hx => hf.unique ((he x).mpr hx)⟩, ?_⟩
    exact fun x hx y hy => ht _ ((he x).mpr hx) y hy

theorem choice_iff [M.Has .extensionality] [M.Has .powerset] :
    s.model.profile .choice ↔ M.profile .choice := by
  rw [profile_selects, profile_selects, s.selects_iff]

omit [M.Has .pairing] [M.Has .union] [M.Has .separation] in
theorem selectsOn_iff (a b : M.Domain) :
    s.model.SelectsOn a b ↔ M.SelectsOn (s.turn a) (s.turn b) := by
  constructor
  · intro h R hd ht
    obtain ⟨F, hf, he⟩ := h R (s.rel_iff.mpr hd) ht
    exact ⟨F, s.function_iff.mp hf, he⟩
  · intro h R hd ht
    obtain ⟨F, hf, he⟩ := h R (s.rel_iff.mp hd) ht
    exact ⟨F, s.function_iff.mpr hf, he⟩

end Switch

end TopologyByExample.Forcing.MembershipModel
