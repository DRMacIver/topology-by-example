/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Presentation

/-!
# Pairing and Union by closure of the name domain

The assumptions concern entries of names. Pairing inserts two
permanent entries. Union flattens two levels of active entries
at the same condition. Neither operation needs a chosen top
condition or a global witness principle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

open MembershipModel

namespace NameModel

namespace Presentation

variable {P : ForcingOrder.{u}} {S : NameModel.{u,v} P} {A : S.Presentation}
  {p q r : P.Condition} {x y z a b : S.Name}

/-- The domain contains a name with just these two permanent entries. -/
def Pairs (A : S.Presentation) : Prop :=
  ∀ a b, ∃ c, ∀ p x, A.active p x c ↔ x = a ∨ x = b

/-- The domain contains a name for the active entries of the active entries. -/
def Unions (A : S.Presentation) : Prop :=
  ∀ a, ∃ b, ∀ p x, A.active p x b ↔ ∃ y, A.active p y a ∧ A.active p x y

theorem Pairs.forces (h : A.Pairs) (p : P.Condition) : S.Forces p zfcPairing := by
  intro ρ
  refine force_all.mpr fun a => force_all.mpr fun b => ?_
  obtain ⟨c, hc⟩ := h a b
  refine force.ex_intro (x := c)
    ⟨⟨((hc p a).mpr (.inl rfl)).mem, ((hc p b).mpr (.inr rfl)).mem⟩,
      (force_ball _).mpr fun q _ x hx => force_or.mpr ?_⟩
  apply ((A.mem_iff q x c).mp hx).map
  rintro r _ ⟨y, hy, he⟩
  rcases (hc r y).mp hy with rfl | rfl
  · exact .inl he
  exact .inr he

theorem Unions.forces (h : A.Unions) (p : P.Condition) : S.Forces p zfcUnion := by
  intro ρ
  refine force_all.mpr fun a => ?_
  obtain ⟨b, hb⟩ := h a
  refine force.ex_intro (x := b) ⟨(force_ball _).mpr fun q _ y hy =>
    (force_ball _).mpr fun r hr x hx => ?_, (force_ball _).mpr fun q _ x hx =>
      (force_bex _).mpr ?_⟩
  · refine A.by_entries (S.regular_mem x b) (hy.mono hr) fun s hs z hz he => ?_
    refine A.by_entries (S.regular_mem x b) ((hx.mono hs).right he) fun t ht u hu he' => ?_
    exact ((hb t u).mpr ⟨z, A.mono hz ht, hu⟩).mem.left he'.symm
  apply ((A.mem_iff q x b).mp hx).map
  rintro r _ ⟨u, hu, he⟩
  obtain ⟨y, hy, huy⟩ := (hb r u).mp hu
  exact ⟨y, hy.mem, huy.mem.left he.symm⟩

end Presentation

end NameModel

end TopologyByExample.Forcing
