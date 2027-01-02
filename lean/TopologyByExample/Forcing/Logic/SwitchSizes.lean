/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Sizes
public import TopologyByExample.Forcing.Logic.SwitchNaturals

/-!
# Relative sizes through a change of membership

For a family of sets the switch acts twice, on the family container
and on each set it contains. Reindexing a definable injection by
the same involution keeps its target bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


namespace Switch

variable (s : Switch M) {a b w : M.Domain}

theorem embeds_iff (a b : M.Domain) :
    s.model.Embeds a b ↔ M.Embeds (s.turn a) (s.turn b) :=
  exists_congr fun _ => and_congr_left' s.function_iff

theorem embeds_turn (a w : M.Domain) :
    s.model.Embeds a (s.turn w) ↔ M.Embeds (s.turn a) w := by
  rw [s.embeds_iff, s.twice]

theorem embeds_image (he : ∀ x, M.mem x b ↔ M.mem (s.turn x) a)
    (h : M.Embeds a w) : M.Embeds b w := by
  obtain ⟨F, hf, ht, hi⟩ := h
  refine ⟨fun x y => F (s.turn x) y, ⟨hf.definable.pre s.definable, ?_, ?_⟩, ?_, ?_⟩
  · exact fun x hx => hf.total _ ((he x).mp hx)
  · exact fun {x _ _} hx => hf.unique ((he x).mp hx)
  · exact fun x hx => ht _ ((he x).mp hx)
  · exact fun x hx z hz y h₀ h₁ =>
      s.injective (hi _ ((he x).mp hx) _ ((he z).mp hz) y h₀ h₁)

theorem inverse_image (he : ∀ x, M.mem x b ↔ M.mem (s.turn x) a) (x) :
    M.mem x a ↔ M.mem (s.turn x) b := by rw [he, s.twice]

theorem union_image (he : ∀ x, M.mem x b ↔ M.mem (s.turn x) (s.turn a))
    (u : M.Domain) : s.model.UnionOf a u ↔ M.UnionOf b (s.turn u) := by
  refine forall_congr' fun x => iff_congr Iff.rfl ?_
  constructor
  · rintro ⟨y, hy, h⟩
    exact ⟨s.turn y, (s.inverse_image he y).mp hy, h⟩
  · rintro ⟨y, hy, h⟩
    exact ⟨s.turn y, (he y).mp hy, by rw [s.mem, s.twice]; exact h⟩

variable [M.Has .pairing] [M.Has .union] [M.Has .separation]

theorem unions_iff (w : M.Domain) : s.model.Unions (s.turn w) ↔ M.Unions w := by
  constructor
  · intro h b hb hk u hu
    obtain ⟨d, hd⟩ := s.image b
    have he : ∀ x, M.mem x b ↔ M.mem (s.turn x) (s.turn (s.turn d)) := by
      rw [s.twice]
      exact s.inverse_image hd
    have hd' : s.model.Embeds (s.turn d) (s.turn w) :=
      (s.embeds_turn _ _).mpr (by rw [s.twice]; exact s.embeds_image hd hb)
    have hk' : ∀ x, s.model.mem x (s.turn d) → s.model.Embeds x (s.turn w) :=
      fun x hx => (s.embeds_turn _ _).mpr (hk _ ((hd x).mp ((s.mem_turn _ _).mp hx)))
    have hu' := (s.union_image he (s.turn u)).mpr (by rw [s.twice]; exact hu)
    have hf := (s.embeds_turn _ _).mp (h _ hd' hk' _ hu')
    rwa [s.twice] at hf
  · intro h a ha hk u hu
    obtain ⟨b, he⟩ := s.image (s.turn a)
    have hb := s.embeds_image he ((s.embeds_turn _ _).mp ha)
    refine (s.embeds_turn _ _).mpr (h _ hb ?_ _ ((s.union_image he u).mp hu))
    intro x hx
    have ht := (s.embeds_turn _ _).mp (hk _ ((he x).mp hx))
    rwa [s.twice] at ht

theorem FixedOn.countableUnions_iff [M.Has .extensionality] [M.Has .powerset]
    {s : Switch M} (h : s.FixedOn w) (hw : M.Naturals w) :
    s.model.profile .countableUnions ↔ M.profile .countableUnions := by
  rw [(h.naturals hw).profile_unions, hw.profile_unions, s.unions_iff]

end Switch

end TopologyByExample.Forcing.MembershipModel
