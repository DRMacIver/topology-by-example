/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.PairingNumbers
public import TopologyByExample.Forcing.Logic.Coding
public import TopologyByExample.Forcing.Logic.Tails

/-!
# Binary codes for finite subsets of the naturals

The number coding a finite word records its length, so leading zeros
cause no ambiguity. Everything, including the induction that recovers
bits, takes place over the model's natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


namespace Arithmetic

variable {w o d i j k a b c x y z f g : M.Domain}

/-- Double the current value and append the i-th bit of a. -/
def AppendBit (M : MembershipModel.{u}) (d a i x y : M.Domain) : Prop :=
  (i ∈ a ∧ ∃ u, M.Edge d x u ∧ M.Next u y) ∨ (i ∉ a ∧ M.Edge d x y)

derive_membership AppendBit

/-- A single number stores both the length and the binary value. -/
def Word (M : MembershipModel.{u}) (w o d i a z : M.Domain) : Prop :=
  ∃ f b, Iteration.Solves M w w o f (AppendBit M d a) ∧ M.Edge f i b ∧ Packs M w d i b z

derive_membership Word unfolding Iteration.Solves

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

theorem Doubles.word (hd : Doubles M w o d) (hw : M.Naturals w) (hi : i ∈ w)
    (a : M.Domain) : ∃ z ∈ w, Word M w o d i a z := by
  have total : ∀ j ∈ w, ∀ x ∈ w, ∃ y ∈ w, AppendBit M d a j x y := by
    intro j _ x hx
    obtain ⟨u, hu, e⟩ := hd.2.1.total hx
    by_cases h : j ∈ a
    · obtain ⟨y, hy, s⟩ := hw.step _ hu
      exact ⟨y, hy, .inl ⟨h, u, e, s⟩⟩
    exact ⟨u, hu, .inr ⟨h, e⟩⟩
  have uniq : ∀ j ∈ w, ∀ x ∈ w, ∀ y ∈ w, ∀ z ∈ w,
      AppendBit M d a j x y → AppendBit M d a j x z → y = z := by
    rintro _ _ _ _ _ _ _ _ (⟨ha, u, e, s⟩ | ⟨ha, e⟩) (⟨hb, v, e', t⟩ | ⟨hb, e'⟩)
    · obtain rfl := hd.2.1.unique e e'
      exact s.unique t
    · exact (hb ha).elim
    · exact (ha hb).elim
    · exact hd.2.1.unique e e'
  obtain ⟨f, hf⟩ := hw.recursion (hw.toInductive.mem_zero hd.1) (AppendBit M d a) total uniq
  obtain ⟨b, hb, e⟩ := hf.1.total hi
  obtain ⟨z, hz, h⟩ := hd.pack hw hi hb
  exact ⟨z, hz, f, b, hf, e, h⟩

omit [M.Has .powerset] [M.Has .union] in
theorem Doubles.read_bit (hd : Doubles M w o d) (hw : M.Naturals w)
    (h : AppendBit M d a i x z) (k : AppendBit M d b i y z) :
    x = y ∧ (i ∈ a ↔ i ∈ b) := by
  rcases h with ⟨ha, u, e, s⟩ | ⟨ha, e⟩ <;> rcases k with ⟨hb, v, e', t⟩ | ⟨hb, e'⟩
  · obtain rfl := hw.predecessor (hd.2.1.target e) s t
    exact ⟨hd.injective hw e e', fun _ => hb, fun _ => ha⟩
  · exact (hd.not_next hw e e' s).elim
  · exact (hd.not_next hw e' e t).elim
  · exact ⟨hd.injective hw e e', fun h => (ha h).elim, fun h => (hb h).elim⟩

omit [M.Has .powerset] [M.Has .union] in
theorem Doubles.read_word (hd : Doubles M w o d) (hw : M.Naturals w)
    (hi : i ∈ w) (hj : j ∈ w) (h : Word M w o d i a z) (k : Word M w o d j b z) :
    i = j ∧ ∀ l ∈ i, l ∈ a ↔ l ∈ b := by
  obtain ⟨f, u, hf, he, hp⟩ := h
  obtain ⟨g, v, hg, ht, hq⟩ := k
  obtain ⟨rfl, rfl⟩ := hd.unpack hw hi hj hp hq
  refine ⟨rfl, ?_⟩
  refine hw.induction (P := fun n => ∀ t, M.Edge f n t → M.Edge g n t →
    ∀ l ∈ n, l ∈ a ↔ l ∈ b) (by set_definable) ?_ ?_ i hi u he ht
  · exact fun n hz _ _ _ l hl => (hz l hl).elim
  intro n hn ih m s t ef eg
  obtain ⟨x, _, ex⟩ := hf.1.total hn
  obtain ⟨y, _, ey⟩ := hg.1.total hn
  obtain ⟨rfl, e⟩ := hd.read_bit hw (hf.2.2 _ hn _ s _ _ ex ef) (hg.2.2 _ hn _ s _ _ ey eg)
  intro l hl
  rcases s.cases hl with rfl | hln
  · exact e
  exact ih _ ex ey l hln

omit [M.Has .powerset] [M.Has .union] in
theorem Doubles.read_set (hd : Doubles M w o d) (hw : M.Naturals w)
    (hi : i ∈ w) (hj : j ∈ w) (ha : a ⊆ i) (hb : b ⊆ j)
    (h : Word M w o d i a z) (k : Word M w o d j b z) : a = b := by
  obtain ⟨rfl, e⟩ := hd.read_word hw hi hj h k
  exact ext fun t =>
    ⟨fun hx => (e t (ha t hx)).mp hx, fun hx => (e t (hb t hx)).mpr hx⟩

end Arithmetic

open Arithmetic Topology

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

theorem Naturals.finite_subsets {w D : M.Domain} (hw : M.Naturals w)
    (h : ∀ x ∈ D, FinitePart M w w x) : M.BoundedBy D w := by
  obtain ⟨o, d, hd⟩ := doubling hw
  apply hw.countable_of_codes D (fun a z => ∃ i ∈ w, a ⊆ i ∧ Word M w o d i a z)
  · intro a ha
    obtain ⟨hs, hf⟩ := h a ha
    obtain ⟨i, hi, hai⟩ := hf.bounded hw hs
    obtain ⟨z, hz, e⟩ := hd.word hw hi a
    exact ⟨z, hz, i, hi, hai, e⟩
  · rintro a _ b _ z _ ⟨i, hi, hai, e⟩ ⟨j, hj, hbj, e'⟩
    exact hd.read_set hw hi hj hai hbj e e'

end TopologyByExample.Forcing.MembershipModel
