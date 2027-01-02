/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.GroundNames

/-!
# Constructing the ground interpretation from generators

Induction on the left ground object verifies faithfulness.
The only set-theoretic hypothesis beyond well-founded membership
in the ground is Extensionality there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

open MembershipModel

namespace NameModel

universe w

variable {P : ForcingOrder.{u}} {S : NameModel.{u,v} P}
  {p q r : P.Condition} {φ ψ : ZFFormula} {ρ σ : Nat → S.Name}
  {V : MembershipModel.{w}}

namespace Presentation

variable {A : S.Presentation} {f : V.Domain → S.Name}

/-- Exactly the ground elements appear as generators, permanently. -/
def Checks (A : S.Presentation) (V : MembershipModel.{w}) (f : V.Domain → S.Name) : Prop :=
  ∀ p a x, A.active p x (f a) ↔ ∃ y, V.mem y a ∧ f y = x

theorem Checks.generates (h : A.Checks V f) (p : P.Condition) (a : V.Domain) (x : S.Name) :
    S.mem p x (f a) ↔ P.DenseBelow p (fun q => ∃ y, V.mem y a ∧ S.eq q x (f y)) := by
  rw [A.mem_iff]
  constructor
  · intro hd
    apply hd.map
    rintro q _ ⟨z, hz, he⟩
    obtain ⟨y, hy, rfl⟩ := (h q a z).mp hz
    exact ⟨y, hy, he⟩
  exact fun hd => hd.map fun q _ ⟨y, hy, he⟩ =>
    ⟨f y, (h q a _).mpr ⟨y, hy, rfl⟩, he⟩

theorem Checks.faithful (h : A.Checks V f)
    (he : ∀ {x y}, (∀ a, V.mem a x ↔ V.mem a y) → x = y)
    {x : V.Domain} (hw : Acc V.mem x) {y : V.Domain} (hf : S.eq p (f x) (f y)) : x = y := by
  induction hw generalizing p y with
  | intro x _ ih =>
    apply he
    intro a
    constructor
    · intro ha
      have hm := ((h p x _).mpr ⟨a, ha, rfl⟩).mem.right hf
      obtain ⟨q, _, b, hb, heq⟩ := ((h.generates _ _ _).mp hm).exists
      exact (ih a ha heq).symm ▸ hb
    intro ha
    have hm := ((h p y _).mpr ⟨a, ha, rfl⟩).mem.right hf.symm
    obtain ⟨q, _, b, hb, heq⟩ := ((h.generates _ _ _).mp hm).exists
    exact (ih b hb heq.symm) ▸ hb

/-- The resulting faithful interpretation of the ground. -/
def Checks.ground (h : A.Checks V f) (hw : WellFounded V.mem)
    (he : ∀ {x y}, (∀ a, V.mem a x ↔ V.mem a y) → x = y) : S.Ground V where
  name := f
  faithful _ x _ := h.faithful he (hw.apply x)
  generate := h.generates

end Presentation

end NameModel

end TopologyByExample.Forcing
