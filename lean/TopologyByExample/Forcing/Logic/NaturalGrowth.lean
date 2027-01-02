/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Cartesian

/-!
# Order and growing sequences on ω

The value of a strictly increasing internal sequence of natural numbers
is at least its index.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}

variable {w i j x y : M.Domain}

theorem Naturals.zero_or_next [M.Has .separation] (hw : M.Naturals w) (hi : i ∈ w) :
    M.IsZero i ∨ ∃ j ∈ w, M.Next j i := by
  refine hw.induction (P := fun n => M.IsZero n ∨ ∃ j ∈ w, M.Next j n)
    (by set_definable) (fun _ hz => .inl hz) ?_ i hi
  exact fun _ h _ _ hs => .inr ⟨_, h, hs⟩

theorem Naturals.asymm [M.Has .separation] (hw : M.Naturals w)
    (hi : i ∈ w) (h : j ∈ i) : i ∉ j :=
  fun e => hw.irrefl hi (hw.transitive hi h _ e)

theorem Naturals.step_up [M.Has .extensionality] [M.Has .separation]
    (hw : M.Naturals w) (hj : j ∈ w) (h : i ∈ j) (hs : M.Next i x) (ht : M.Next j y) :
    x ∈ y := (ht _).mpr (hw.next_le hs hj h)

theorem Naturals.increase [M.Has .separation] [M.Has .extensionality] [M.Has .pairing]
    (hw : M.Naturals w) {f : M.Domain}
    (hf : M.Maps w w f) (hs : ∀ i ∈ w, ∀ j, M.Next i j →
      ∀ x y, M.Edge f i x → M.Edge f j y → x ∈ y)
    (hi : i ∈ w) (hx : M.Edge f i x) : i = x ∨ i ∈ x := by
  refine hw.induction (P := fun n => ∀ t, M.Edge f n t → n = t ∨ n ∈ t)
    (by set_definable) ?_ ?_ i hi x hx
  · intro n hz t he
    exact (hw.zero_or_mem hz (hf.target he)).imp_left Eq.symm
  · intro n hn ih m hm t he
    obtain ⟨s, _, hes⟩ := hf.total hn
    have hst := hs n hn m hm s t hes he
    have ht := hf.target he
    have hnt : n ∈ t := (ih _ hes).elim (fun e => e.symm ▸ hst) (hw.transitive ht hst _)
    exact hw.next_le hm ht hnt

end TopologyByExample.Forcing.MembershipModel
