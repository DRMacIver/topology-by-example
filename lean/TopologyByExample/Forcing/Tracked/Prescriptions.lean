/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Annuli
import TopologyByExample.Forcing.Combinatorics.Often
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Locally constant extensions of prescribed colours

For each annulus `m`, prescribe finitely many colours on sets with disjoint
closures there. Each point in that annulus has a basic neighbourhood on
which at most one colour is prescribed. Use the first such neighbourhood
in the enumeration of the clopen basis. The index of the neighbourhood is
locally constant, as the choice depends on finitely many clopen tests.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked.Colour

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {K B e s x y b i j n m : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- Every neighbourhood of `x` contains a point satisfying `P`. -/
def Nearby (B : ZFSet.{u}) (P : ZFSet.{u} → Prop) (x : ZFSet.{u}) : Prop :=
  ∀ b ∈ B, x ∈ b → ∃ y ∈ b, P y

/-- At most one colour below the annulus number is prescribed arbitrarily close to `x`. -/
def Exclusive (B : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (m x : ZFSet.{u}) : Prop :=
  ∀ i ∈ m, ∀ j ∈ m, Nearby B (R m i) x → Nearby B (R m j) x → i = j

private def Paint (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (m b i : ZFSet.{u}) : Prop :=
  (∀ j ∈ m, ∀ y ∈ b, R m j y → j = i) ∧ ((∀ j ∈ m, ∀ y ∈ b, ¬R m j y) → i = ∅)

private theorem Paint.unique (h : Paint R m b i) (h' : Paint R m b j) : i = j := by
  by_cases ht : ∀ k ∈ m, ∀ y ∈ b, ¬R m k y
  · exact (h.2 ht).trans (h'.2 ht).symm
  push Not at ht
  obtain ⟨k, hk, y, hy, hr⟩ := ht
  exact (h.1 k hk y hy hr).symm.trans (h'.1 k hk y hy hr)

private theorem exists_paint (h : Puncture K B s) (hx : x ∈ K) (hm : m ∈ ZFSet.omega)
    (hu : Exclusive B R m x) :
    ∃ b ∈ B, x ∈ b ∧ ∃ i ∈ ZFSet.omega, Paint R m b i := by
  obtain ⟨i, hi, he, ho⟩ : ∃ i ∈ ZFSet.omega, (∀ j ∈ m, Nearby B (R m j) x → j = i) ∧
      (i = ∅ ∨ i ∈ m ∧ Nearby B (R m i) x) := by
    by_cases hp : ∃ i ∈ m, Nearby B (R m i) x
    · obtain ⟨i, hi, hh⟩ := hp
      exact ⟨i, isOrdinal_omega.isTransitive _ hm hi,
        fun j hj h ↦ hu j hj i hi h hh, .inr ⟨hi, hh⟩⟩
    exact ⟨∅, ZFSet.omega_zero, fun j hj h ↦ (hp ⟨j, hj, h⟩).elim, .inl rfl⟩
  have hq (j) (hj : j ∈ m) : ∃ b ∈ B, x ∈ b ∧ ∀ y ∈ b, R m j y → j = i := by
    by_cases hji : j = i
    · exact ⟨K, h.top, hx, fun _ _ _ ↦ hji⟩
    have hn : ¬Nearby B (R m j) x := fun hh ↦ hji (he j hj hh)
    unfold Nearby at hn
    push Not at hn
    obtain ⟨b, hb, hxb, h⟩ := hn
    exact ⟨b, hb, hxb, fun y hy hr ↦ (h y hy hr).elim⟩
  obtain ⟨b, hb, hxb, hs⟩ := h.finite (Q := fun j y ↦ R m j y → j = i) hx hm hq
  refine ⟨b, hb, hxb, i, hi, fun j hj y hy ↦ hs y hy j hj, fun hmiss ↦ ?_⟩
  rcases ho with ho | ⟨him, hp⟩
  · exact ho
  · obtain ⟨y, hy, hr⟩ := hp b hb hxb
    exact (hmiss i him y hy hr).elim

private def First (e : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (m x n : ZFSet.{u}) : Prop :=
  x ∈ apply e n ∧ (∃ i ∈ ZFSet.omega, Paint R m (apply e n) i) ∧
    ∀ k ∈ n, ¬(x ∈ apply e k ∧ ∃ i ∈ ZFSet.omega, Paint R m (apply e k) i)

private def Select (e s : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (x i : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega, Annulus e s x m →
    ∃ n ∈ ZFSet.omega, First e R m x n ∧ Paint R m (apply e n) i

private theorem exists_select (h : Puncture K B s) (he : Lists B e)
    (hu : ∀ x ∈ K, ∀ m ∈ ZFSet.omega, Annulus e s x m → Exclusive B R m x)
    (x) (hx : x ∈ K) : ∃ i ∈ ZFSet.omega, Select e s R x i := by
  by_cases ha : ∃ m ∈ ZFSet.omega, Annulus e s x m
  · obtain ⟨m, hm, ha⟩ := ha
    obtain ⟨b, hb, hxb, hi⟩ := exists_paint h hx hm (hu x hx m hm ha)
    obtain ⟨k, hk, rfl⟩ := he.2 b hb
    obtain ⟨n, hn, ⟨hxn, i, hi, hpi⟩, hs⟩ := Hechler.exists_least
      (P := fun n ↦ x ∈ apply e n ∧ ∃ i ∈ ZFSet.omega, Paint R m (apply e n) i)
      hk ⟨hxb, hi⟩
    refine ⟨i, hi, fun a hω ha' ↦ ?_⟩
    obtain rfl := ha.unique hm ha' hω
    exact ⟨n, hn, ⟨hxn, ⟨i, hi, hpi⟩, hs⟩, hpi⟩
  exact ⟨∅, ZFSet.omega_zero, fun m hm h ↦ (ha ⟨m, hm, h⟩).elim⟩

private theorem First.eq_of_agree {l : ZFSet.{u}} (hx : First e R m x n)
    (hy : First e R m y l) (hn : n ∈ ZFSet.omega) (hl : l ∈ ZFSet.omega)
    (ha : ∀ k ∈ insert n n, x ∈ apply e k ↔ y ∈ apply e k) : n = l := by
  rcases (isOrdinal_omega.mem hn).mem_trichotomous (isOrdinal_omega.mem hl) with h | rfl | h
  · exact (hy.2.2 n h ⟨(ha n (ZFSet.mem_insert _ _)).mp hx.1, hx.2.1⟩).elim
  · rfl
  · exact (hx.2.2 l h ⟨(ha l (ZFSet.mem_insert_of_mem _ h)).mpr hy.1, hy.2.1⟩).elim

private theorem Annulus.transfer (h : Annulus e s x m)
    (ha : ∀ k ∈ insert m m, x ∈ apply e k ↔ y ∈ apply e k) : Annulus e s y m :=
  ⟨h.1, fun h' ↦ h.2.1 ((ha m (ZFSet.mem_insert _ _)).mpr h'),
    fun k hk hs ↦ (ha k (ZFSet.mem_insert_of_mem _ hk)).mp (h.2.2 k hk hs)⟩

/-- Extend the finitely many prescriptions per annulus to a function which is locally
constant outside the intersection of the neighbourhoods of `s`. -/
theorem exists_extension (hK : K ∈ V) (h : Puncture K B s) (he : e ∈ V) (he' : Lists B e)
    (hR : Definable3 V R)
    (hu : ∀ x ∈ K, ∀ m ∈ ZFSet.omega, Annulus e s x m → Exclusive B R m x) :
    ∃ f ∈ V, ZFSet.IsFunc K ZFSet.omega f ∧
      (∀ x ∈ K, Outside B s x → ∃ b ∈ B, x ∈ b ∧ ∀ y ∈ b, apply f y = apply f x) ∧
      ∀ x ∈ K, ∀ m ∈ ZFSet.omega, Annulus e s x m → ∀ i ∈ m, R m i x → apply f x = i := by
  have hs := trans hK h.point
  have hd : Definable2 V (Select e s R) := by
    unfold Select Annulus First Paint
    zfdef [hR]
  obtain ⟨f, hf, hff, hf'⟩ :=
    exists_selector_of_definable hK omega_mem hd (exists_select h he' hu)
  refine ⟨f, hf, hff, ?_, ?_⟩
  · intro x hx ho
    obtain ⟨m, hm, ha⟩ := he'.exists_annulus ho
    obtain ⟨n, hn, hn', hp⟩ := hf' x hx m hm ha
    obtain ⟨b, hb, hxb, ha'⟩ := h.agree he' hx
      (Hechler.omega_union (ZFSet.omega_succ hm) (ZFSet.omega_succ hn))
    refine ⟨b, hb, hxb, fun y hy ↦ ?_⟩
    have hm' := ha.transfer (y := y) fun k hk ↦ ha' y hy k (ZFSet.mem_union.mpr (.inl hk))
    obtain ⟨l, hl, hl', hp'⟩ := hf' y (h.sub b hb hy) m hm hm'
    obtain rfl := hn'.eq_of_agree hl' hn hl
      fun k hk ↦ ha' y hy k (ZFSet.mem_union.mpr (.inr hk))
    exact hp'.unique hp
  · intro x hx m hm ha i hi hr
    obtain ⟨n, _, hxn, hp⟩ := hf' x hx m hm ha
    exact (hp.1 i hi x hxn.1 hr).symm

end TopologyByExample.Forcing.Tracked.Colour
