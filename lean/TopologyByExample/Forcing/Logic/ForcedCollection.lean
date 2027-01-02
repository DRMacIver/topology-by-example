/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Presentation

/-!
# Collection by bounding partial witnesses

Only a set of names covering some available witnesses is required.
We index the request by an immediate child and a condition. This
form works in symmetric systems where the witnesses cannot be
chosen equivariantly.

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

/-- A bound for a partial relation on the generators. There is no
function choosing witnesses in the forced universe. -/
def BoundsWitnesses (A : S.Presentation) : Prop :=
  ∀ a φ ρ, ∃ b, ∀ x, A.Child x a → ∀ p,
    (∃ y, S.force p φ (cons x (cons y ρ))) →
      ∃ y, S.mem p y b ∧ S.force p φ (cons x (cons y ρ))

private theorem swap (φ : ZFFormula) (ρ : Nat → S.Name) (x y a : S.Name) :
    S.force p (φ.reindex (fun | 0 => 1 | 1 => 0 | k + 2 => k + 3))
      (cons y (cons x (cons a ρ))) ↔ S.force p φ (cons x (cons y ρ)) := by
  rw [force_reindex]
  apply force_congr
  intro i _
  cases i with
  | zero => rfl
  | succ i => cases i <;> rfl

private theorem swap_bound (φ : ZFFormula) (ρ : Nat → S.Name) (x y a b : S.Name) :
    S.force p (φ.reindex (fun | 0 => 1 | 1 => 0 | k + 2 => k + 4))
      (cons y (cons x (cons b (cons a ρ)))) ↔ S.force p φ (cons x (cons y ρ)) := by
  rw [force_reindex]
  apply force_congr
  intro i _
  cases i with
  | zero => rfl
  | succ i => cases i <;> rfl

theorem BoundsWitnesses.forces (h : A.BoundsWitnesses) (φ : ZFFormula) (n : Nat)
    (p : P.Condition) : S.Forces p (zfcCollection φ n) := by
  apply Forces.allN
  intro ρ
  refine force_all.mpr fun a => force_imp.mpr fun q _ ht => ?_
  obtain ⟨b, hb⟩ := h a φ ρ
  refine force.ex_intro (x := b) ((force_ball _).mpr fun r hr x hx => (force_bex _).mpr ?_)
  intro s hs
  obtain ⟨t, ht', z, hz, he⟩ := A.represent (hx.mono hs)
  have htq := P.trans ht' (P.trans hs hr)
  obtain ⟨u, hu, y, hy⟩ := (force_ball _).mp ht t htq z hz.mem t (P.refl t)
  obtain ⟨v, hv, hf⟩ := hb z hz.child u ⟨y, (swap φ ρ z y a).mp hy⟩
  exact ⟨u, P.trans hu ht', v, hv,
    (swap_bound φ ρ x v a b).mpr (hf.replace (he.mono hu).symm)⟩

end Presentation

end NameModel

end TopologyByExample.Forcing
