/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Doubling

/-!
# An injection from ω × ω into ω

Pair i and j by doubling the odd number 2j + 1 exactly i times.
The relation needed for coding finite tuples is definable from
the internal doubling graph. Its first argument is strictly smaller
than the resulting number.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


namespace Arithmetic

variable {w o d i j k l x y z f : M.Domain}

/-- Starting at an odd number, iterate doubling. -/
def Packs (M : MembershipModel.{u}) (w d i j z : M.Domain) : Prop :=
  ∃ x y f, M.Edge d j x ∧ M.Next x y ∧
    Iteration.Solves M w w y f (fun _ => M.Edge d) ∧ M.Edge f i z

derive_membership Packs unfolding Iteration.Solves

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

theorem Doubles.pack (hd : Doubles M w o d) (hw : M.Naturals w) (hi : i ∈ w) (hj : j ∈ w) :
    ∃ z ∈ w, Packs M w d i j z := by
  obtain ⟨x, hx, he⟩ := hd.2.1.total hj
  obtain ⟨y, hy, hs⟩ := hw.step x hx
  obtain ⟨f, hf⟩ := hw.recursion hy (fun _ => M.Edge d)
    (fun _ _ _ hn => hd.2.1.total hn) (fun _ _ _ _ _ _ _ _ => hd.2.1.unique)
  obtain ⟨z, hz, he'⟩ := hf.1.total hi
  exact ⟨z, hz, x, y, f, he, hs, hf, he'⟩

omit [M.Has .union] [M.Has .powerset] in
theorem Packs.unique (h : Packs M w d i j x) (k : Packs M w d i j y)
    (hw : M.Naturals w) (hd : Doubles M w o d) : x = y := by
  obtain ⟨p, a, f, hp, ha, hf, hx⟩ := h
  obtain ⟨q, b, g, hq, hb, hg, hy⟩ := k
  obtain rfl := hd.2.1.unique hp hq
  obtain rfl := ha.unique hb
  obtain rfl := hf.unique hg hw (fun _ _ _ _ _ _ _ _ => hd.2.1.unique)
  exact hf.1.unique hx hy

omit [M.Has .union] [M.Has .powerset] [M.Has .separation] in
theorem Packs.start (h : Packs M w d i j x) (hz : M.IsZero i) :
    ∃ y, M.Edge d j y ∧ M.Next y x := by
  obtain ⟨p, a, f, hp, ha, hf, hx⟩ := h
  exact ⟨p, hp, hf.1.unique (hf.2.1 i hz) hx ▸ ha⟩

omit [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation] in
theorem Packs.previous (h : Packs M w d i j x) (hk : k ∈ w) (hs : M.Next k i) :
    ∃ y ∈ w, Packs M w d k j y ∧ M.Edge d y x := by
  obtain ⟨p, a, f, hp, ha, hf, hx⟩ := h
  obtain ⟨y, hy, he⟩ := hf.1.total hk
  exact ⟨y, hy, ⟨p, a, f, hp, ha, hf, he⟩, hf.2.2 k hk i hs y x he hx⟩

omit [M.Has .union] [M.Has .powerset] in
theorem Doubles.unpack (hd : Doubles M w o d) (hw : M.Naturals w) (hi : i ∈ w) (hk : k ∈ w)
    (h : Packs M w d i j z) (h' : Packs M w d k l z) : i = k ∧ j = l := by
  refine hw.induction (P := fun a => ∀ b ∈ w, ∀ t, Packs M w d a j t →
    Packs M w d b l t → a = b ∧ j = l) (by set_definable) ?_ ?_ i hi k hk z h h'
  · intro a ha b hb t h₁ h₂
    obtain ⟨p, hp, hs⟩ := h₁.start ha
    rcases hw.zero_or_next hb with hz | ⟨c, hc, hcb⟩
    · obtain ⟨q, hq, ht⟩ := h₂.start hz
      obtain rfl := hw.predecessor (hd.2.1.target hp) hs ht
      exact ⟨ha.unique hz, hd.injective hw hp hq⟩
    · obtain ⟨q, _, _, he⟩ := h₂.previous hc hcb
      exact (hd.not_next hw hp he hs).elim
  · intro a ha ih a' hs b hb t h₁ h₂
    obtain ⟨p, _, hp, hpt⟩ := h₁.previous ha hs
    rcases hw.zero_or_next hb with hz | ⟨c, hc, hcb⟩
    · obtain ⟨q, hq, ht⟩ := h₂.start hz
      exact (hd.not_next hw hq hpt ht).elim
    · obtain ⟨q, _, hq, hqt⟩ := h₂.previous hc hcb
      obtain rfl := hd.injective hw hpt hqt
      obtain ⟨rfl, e⟩ := ih c hc p hp hq
      exact ⟨hs.unique hcb, e⟩

omit [M.Has .union] [M.Has .powerset] in
theorem Doubles.grows (hd : Doubles M w o d) (hw : M.Naturals w) (hi : M.Edge d i x)
    (hn : j ∈ i) : i ∈ x := by
  have hf := hd.2.1
  have hw' := hf.source hi
  rcases hw.zero_or_next hw' with hz | ⟨k, hk, hs⟩
  · exact (hz _ hn).elim
  obtain ⟨p, hp, he⟩ := hf.total hk
  obtain ⟨q, hq, hx⟩ := hd.2.2.2 _ hk _ hs _ _ he hi
  have hkp := hw.increase hf (fun _ _ _ h _ _ hu hv => hd.strict hw hu hv h.mem) hk he
  have hkq := (hq k).mpr hkp
  exact (hx i).mpr (hw.next_le hs (hw.toInductive.mem_next hp hq) hkq)

omit [M.Has .union] [M.Has .powerset] in
theorem Doubles.above (hd : Doubles M w o d) (hw : M.Naturals w)
    (hi : i ∈ w) (h : Packs M w d i j z) : i ∈ z := by
  refine hw.induction (P := fun a => ∀ t, Packs M w d a j t → a ∈ t)
    (by set_definable) ?_ ?_ i hi z h
  · intro a ha t ht
    obtain ⟨p, hp, hs⟩ := ht.start ha
    exact (hs _).mpr ((hw.zero_or_mem ha (hd.2.1.target hp)).imp_left Eq.symm)
  · intro a ha ih b hb t ht
    obtain ⟨p, hp, he, hd'⟩ := ht.previous ha hb
    have hap := ih p he
    have hpt := hd.grows hw hd' hap
    exact (hw.next_le hb hp hap).elim (fun e => e.symm ▸ hpt)
      (hw.transitive (hd.2.1.target hd') hpt _)

end Arithmetic

end TopologyByExample.Forcing.MembershipModel
