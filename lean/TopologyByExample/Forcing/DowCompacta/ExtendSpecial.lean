/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.ColourOrder
import TopologyByExample.Forcing.Model.Naturals

/-!
# Extending the rectangle cover by one point

The new column and the new row of the complement are rectangles.
Reserve two colours for them and move the old colours up by two.
The argument only requires agreement on the old square.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel FSFrame

variable {V : Set ZFSet.{u}} [TransitiveModel V] {d b H J c : ZFSet.{u}}

theorem Same.special (h : Same b H J) (hbd : b ⊆ d) (hc : Special d H c) :
    Special b J c := by
  refine ⟨fun x hx y hy a ha z hz n hn h₁ h₂ h₃ ↦
    hc.1 x (hbd hx) y (hbd hy) a (hbd ha) z (hbd hz) n hn h₁ h₂ ((h _ hz _ hx).mpr h₃), ?_⟩
  exact fun x hx y hy hn ↦ hc.2 x (hbd hx) y (hbd hy) (mt (h y hy x hx).mp hn)

private def up (n : ZFSet.{u}) := insert (insert n n) (insert n n)

private theorem nonempty_succ (n : ZFSet.{u}) : insert n n ≠ ∅ :=
  fun he ↦ ZFSet.notMem_empty n (he ▸ ZFSet.mem_insert n n)

private theorem up_ne_one (n : ZFSet.{u}) : up n ≠ insert ∅ ∅ :=
  fun he ↦ nonempty_succ _ (insert_self_inj he)

private def Extended (d J c x y n : ZFSet.{u}) : Prop :=
  (n = ∅ ∧ x = d ∧ ZFSet.pair y x ∉ J) ∨
  (n = insert ∅ ∅ ∧ y = d ∧ ZFSet.pair y x ∉ J) ∨
  (x ∈ d ∧ y ∈ d ∧ ∃ m ∈ ZFSet.omega, n = up m ∧ mark x y m ∈ c)

private theorem cross (hs : Same d H J) (hc : Special d H c) {x y a z n : ZFSet.{u}}
    (h : Extended d J c x y n) (g : Extended d J c a z n) : ZFSet.pair z x ∉ J := by
  rcases h with ⟨rfl, rfl, -⟩ | ⟨rfl, hyd, h⟩ | ⟨hx, hy, m, hm, rfl, h⟩
  · rcases g with ⟨-, rfl, h⟩ | ⟨he, -⟩ | ⟨-, -, k, -, he, -⟩
    · exact h
    · exact (nonempty_succ _ he.symm).elim
    exact (nonempty_succ _ he.symm).elim
  · rcases g with ⟨he, -⟩ | ⟨-, hz, -⟩ | ⟨-, -, k, -, he, -⟩
    · exact (nonempty_succ _ he).elim
    · rw [hz, ← hyd]
      exact h
    exact (up_ne_one k he.symm).elim
  rcases g with ⟨he, -⟩ | ⟨he, -⟩ | ⟨ha, hz, k, -, he, g⟩
  · exact (nonempty_succ _ he).elim
  · exact (up_ne_one _ he).elim
  obtain rfl := insert_self_inj (insert_self_inj he)
  exact mt (hs z hz x hx).mpr (hc.1 x hx y hy a ha z hz m hm h g)

private theorem cover (hs : Same d H J) (hc : Special d H c) {x y : ZFSet.{u}}
    (hx : x ∈ insert d d) (hy : y ∈ insert d d) (h : ZFSet.pair y x ∉ J) :
    ∃ n ∈ ZFSet.omega, Extended d J c x y n := by
  rcases ZFSet.mem_insert_iff.mp hx with he | hx
  · exact ⟨_, ZFSet.omega_zero, .inl ⟨rfl, he, h⟩⟩
  rcases ZFSet.mem_insert_iff.mp hy with he | hy
  · exact ⟨_, ZFSet.omega_succ ZFSet.omega_zero, .inr (.inl ⟨rfl, he, h⟩)⟩
  obtain ⟨m, hm, ht⟩ := hc.2 x hx y hy (mt (hs y hy x hx).mp h)
  exact ⟨_, ZFSet.omega_succ (ZFSet.omega_succ hm), .inr (.inr ⟨hx, hy, m, hm, rfl, ht⟩)⟩

/-- Specialness survives any one-point extension of the relation. -/
theorem Special.extend (hc : Special d H c) (hs : Same d H J) (hd : d ∈ V)
    (hJ : J ∈ V) (hm : c ∈ V) : ∃ e ∈ V, Special (insert d d) J e := by
  let P (t : ZFSet.{u}) := Extended d J c
    (pairFst (pairFst t)) (pairSnd (pairFst t)) (pairSnd t)
  let e := ZFSet.sep P (triples (insert d d))
  have he : e ∈ V := sep_mem_of_definable (by unfold P Extended up mark pairFst pairSnd; zfdef)
    (triples_mem (insert_mem hd hd))
  have hiff (x y n : ZFSet.{u}) : P (mark x y n) ↔ Extended d J c x y n := by
    simp only [P, mark, pairFst_pair, pairSnd_pair]
  refine ⟨e, he, fun x _ y _ a _ z _ n _ h g ↦ cross hs hc
    ((hiff x y n).mp (ZFSet.mem_sep.mp h).2) ((hiff a z n).mp (ZFSet.mem_sep.mp g).2), ?_⟩
  intro x hx y hy h
  obtain ⟨n, hn, ht⟩ := cover hs hc hx hy h
  exact ⟨n, hn, ZFSet.mem_sep.mpr ⟨mark_mem hx hy hn, (hiff _ _ _).mpr ht⟩⟩

end TopologyByExample.Forcing.DowCompacta
