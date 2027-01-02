/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.SetOperations

/-!
# The internal order of the natural numbers

All inductions use Separation. The least-element result concerns
internal sets. An external subset of a nonstandard ω may have no
least element.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


variable [M.Has .separation] {w i j k n m a : M.Domain}

namespace Naturals

theorem down (h : M.Naturals w) (hn : n ∈ w) : n ⊆ w := by
  refine h.induction (P := fun a => a ⊆ w) (by set_definable)
    (fun _ hz => hz.subset w) ?_ n hn
  intro x hx ih y hy z hz
  exact (hy.cases hz).elim (fun e => e.symm ▸ hx) (ih z)

theorem transitive (h : M.Naturals w) (hn : n ∈ w) (hi : i ∈ n) : i ⊆ n := by
  refine h.induction (P := fun a => ∀ x ∈ a, x ⊆ a) (by set_definable)
    (fun _ hz x hx => (hz x hx).elim) ?_ n hn i hi
  intro x _ ih y hy z hz
  rcases hy.cases hz with rfl | hzx
  · exact hy.subset
  · exact subset_trans (ih _ hzx) hy.subset

theorem irrefl (h : M.Naturals w) (hn : n ∈ w) : n ∉ n := by
  refine h.induction (P := fun a => a ∉ a) (by set_definable)
    (fun _ hz => hz _) ?_ n hn
  intro x hx ih y hy hh
  rcases hy.cases hh with rfl | hyx
  · exact ih hh
  · exact ih (h.transitive hx hyx _ hy.mem)

theorem next_le (h : M.Naturals w) [M.Has .extensionality]
    (hi : M.Next i j) (hn : n ∈ w) (hin : i ∈ n) : j = n ∨ j ∈ n := by
  refine h.induction (P := fun a => i ∈ a → j = a ∨ j ∈ a) (by set_definable)
    (fun _ hz ha => (hz i ha).elim) ?_ n hn hin
  intro x _ ih y hy hyi
  rcases hy.cases hyi with rfl | hxi
  · exact .inl (hi.unique hy)
  · exact .inr ((hy _).mpr (ih hxi))

variable [M.Has .extensionality]

theorem compare (h : M.Naturals w) (hi : i ∈ w) (hj : j ∈ w) : i ∈ j ∨ i = j ∨ j ∈ i := by
  refine h.induction (P := fun a => a ∈ j ∨ a = j ∨ j ∈ a) (by set_definable)
    ?_ ?_ i hi
  · intro e he
    exact (h.zero_or_mem he hj).elim (fun e => .inr (.inl e.symm)) .inl
  · intro x _ ih y hy
    rcases ih with hx | rfl | hx
    · exact (h.next_le hy hj hx).elim (fun e => .inr (.inl e)) .inl
    · exact .inr (.inr hy.mem)
    · exact .inr (.inr (hy.subset _ hx))

theorem upper (h : M.Naturals w) (hi : i ∈ w) (hj : j ∈ w) :
    ∃ k ∈ w, i ∈ k ∧ j ∈ k := by
  rcases h.compare hi hj with e | e | e
  · obtain ⟨k, hk, h'⟩ := h.step j hj
    exact ⟨k, hk, h'.subset _ e, h'.mem⟩
  · subst i
    obtain ⟨k, hk, h'⟩ := h.step j hj
    exact ⟨k, hk, h'.mem, h'.mem⟩
  · obtain ⟨k, hk, h'⟩ := h.step i hi
    exact ⟨k, hk, h'.mem, h'.subset _ e⟩

omit [M.Has .extensionality] in
theorem minimal (h : M.Naturals w) (hn : n ∈ w) (ha : n ∈ a) :
    ∃ m ∈ a, m ∈ w ∧ ∀ k ∈ m, k ∉ a := by
  apply Classical.byContradiction
  intro hf
  have step (m) (hm : m ∈ w) (hp : ∀ k ∈ m, k ∉ a) : m ∉ a :=
    fun e => hf ⟨m, e, hm, hp⟩
  apply step n hn _ ha
  refine h.induction (P := fun x => ∀ k ∈ x, k ∉ a) (by set_definable)
    (fun _ hz k hk => (hz k hk).elim) ?_ n hn
  intro x hx ih y hy k hk
  exact (hy.cases hk).elim (fun e => e.symm ▸ step x hx ih) (ih k)

theorem least_member (h : M.Naturals w) (ha : a ⊆ w) (hne : ∃ x, x ∈ a) :
    ∃ i ∈ a, ∀ j ∈ a, i = j ∨ i ∈ j := by
  obtain ⟨n, hn⟩ := hne
  obtain ⟨x, hx, hxw, hmin⟩ := h.minimal (ha _ hn) hn
  refine ⟨x, hx, fun y hy => ?_⟩
  rcases h.compare hxw (ha _ hy) with e | e | e
  · exact .inr e
  · exact .inl e
  · exact (hmin _ e hy).elim

end Naturals

end TopologyByExample.Forcing.MembershipModel
