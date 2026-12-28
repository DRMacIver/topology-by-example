/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Finite
public import TopologyByExample.Forcing.CohenSymmetry.Names

/-!
# Partial renamings of Cohen conditions

A partial bijection between sets of coordinates transports finite conditions,
discarding assignments outside its domain. The transported condition belongs
to the ground model even if the partial bijection itself is external.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

variable {κ p q : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Value b of bit m at coordinate i in condition p. -/
def Bit (p i m b : ZFSet.{u}) : Prop := ZFSet.pair (ZFSet.pair i m) b ∈ p

/-- A partial bijection of coordinates, expressed as a relation. -/
structure Renaming (κ : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- Both coordinates are valid. -/
  valid : ∀ {i j}, R i j → i ∈ κ ∧ j ∈ κ
  /-- One target for each source. -/
  right : ∀ {i j k}, R i j → R i k → j = k
  /-- One source for each target. -/
  left : ∀ {i j k}, R i k → R j k → i = j

/-- Copying in the reverse direction. -/
theorem Renaming.symm (h : Renaming κ R) : Renaming κ (fun i j ↦ R j i) :=
  ⟨fun h' ↦ (h.valid h').symm, fun x y ↦ h.left x y, fun x y ↦ h.right x y⟩

/-- Every assignment in the domain of the renaming is copied. -/
def Copies (R : ZFSet.{u} → ZFSet.{u} → Prop) (p q : ZFSet.{u}) : Prop :=
  ∀ i j, R i j → ∀ m b, Bit p i m b → Bit q j m b

/-- The assignments of two conditions agree wherever the renaming relates them. -/
def Agree (R : ZFSet.{u} → ZFSet.{u} → Prop) (p q : ZFSet.{u}) : Prop :=
  ∀ i j, R i j → ∀ m b c, Bit p i m b → Bit q j m c → b = c

variable {M : Set ZFSet.{u}} [TransitiveModel M] (hk : κ ∈ M)

/-- Functionality at a single coordinate. -/
theorem bit_unique (hp : p ∈ (cohenPoset M κ hk).P) {i m b c : ZFSet.{u}}
    (hb : Bit p i m b) (hc : Bit p i m c) : b = c :=
  ((mem_cohenPoset_P hk).mp hp).2.2.1.2 _ _ _ hb hc

/-- All members of a Cohen condition are bit assignments. -/
theorem exists_bit (hp : p ∈ (cohenPoset M κ hk).P)
    {x : ZFSet.{u}} (hx : x ∈ p) :
    ∃ i m b, x = ZFSet.pair (ZFSet.pair i m) b ∧ Bit p i m b := by
  obtain ⟨u, hu, b, _, rfl⟩ := ZFSet.mem_prod.mp (((mem_cohenPoset_P hk).mp hp).2.1 hx)
  obtain ⟨i, _, m, _, rfl⟩ := ZFSet.mem_prod.mp hu
  exact ⟨i, m, b, rfl, hx⟩

/-- The condition itself is finite as an external set of assignments. -/
theorem finite_bits (hp : p ∈ (cohenPoset M κ hk).P) : Set.Finite {x | x ∈ p} := by
  obtain ⟨_, _, hf, hfin⟩ := (mem_cohenPoset_P hk).mp hp
  refine (Set.Finite.image (fun x ↦ ZFSet.pair x (apply p x)) (IsFiniteIn.finite hfin)).subset ?_
  intro x hx
  obtain ⟨u, b, rfl⟩ := hf.1 x hx
  exact ⟨u, mem_dom.mpr ⟨b, hx⟩, congrArg (ZFSet.pair u) (apply_eq_of_mem hf hx)⟩

/-- Transport a condition. Only assignments in the domain of R survive. -/
theorem Renaming.image (hr : Renaming κ R) (hp : p ∈ (cohenPoset M κ hk).P) :
    ∃ q ∈ (cohenPoset M κ hk).P, ∀ j m b, Bit q j m b ↔ ∃ i, R i j ∧ Bit p i m b := by
  let T (x y : ZFSet.{u}) := ∃ i j m b, R i j ∧
    x = ZFSet.pair (ZFSet.pair i m) b ∧ y = ZFSet.pair (ZFSet.pair j m) b
  let s := {y | ∃ x ∈ p, T x y}
  have hs : s.Finite := by
    refine finite_of_relation (finite_bits hk hp) T ?_ (fun _ h ↦ h)
    rintro _ _ _ _ ⟨i, j, m, b, hij, rfl, rfl⟩ ⟨a, k, n, c, hak, he, rfl⟩
    obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    rw [hr.right hij hak]
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hs' : s ⊆ M := by
    rintro _ ⟨x, hx, i, j, m, b, hij, rfl, rfl⟩
    obtain ⟨⟨_, hm⟩, hb⟩ := bit_bounds hk hp hx
    exact pair_mem (pair_mem (trans hk (hr.valid hij).2) (trans hw hm))
      (trans (trans hw (zfNat_mem_omega 2)) hb)
  obtain ⟨q, hqm, hqf, hq⟩ := exists_isFiniteIn_of_finite hs hs'
  have bit (j m b : ZFSet.{u}) : Bit q j m b ↔ ∃ i, R i j ∧ Bit p i m b := by
    rw [Bit, hq]
    constructor
    · rintro ⟨_, hx, i, k, m', b', hik, rfl, he⟩
      obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact ⟨i, hik, hx⟩
    rintro ⟨i, hij, hi⟩
    exact ⟨_, hi, i, j, m, b, hij, rfl, rfl⟩
  have sub : q ⊆ ZFSet.prod (ZFSet.prod κ ZFSet.omega) (zfNat 2) := by
    intro x hx
    obtain ⟨_, h, i, j, m, b, hij, rfl, rfl⟩ := (hq x).mp hx
    obtain ⟨⟨_, hm⟩, hb⟩ := bit_bounds hk hp h
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨(hr.valid hij).2, hm⟩, hb⟩
  refine ⟨q, (mem_cohenPoset_P hk).mpr ⟨hqm, sub, ⟨?_, ?_⟩,
    isFiniteIn_of_finite (dom_mem hqm) (finite_dom (IsFiniteIn.finite hqf))⟩, bit⟩
  · intro x hx
    obtain ⟨u, _, v, _, he⟩ := ZFSet.mem_prod.mp (sub hx)
    exact ⟨u, v, he⟩
  intro x b c hb hc
  obtain ⟨j, _, m, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (sub hb)).1
  obtain ⟨i, hij, h₁⟩ := (bit j m b).mp hb
  obtain ⟨k, hkj, h₂⟩ := (bit j m c).mp hc
  exact bit_unique hk hp h₁ (hr.left hkj hij ▸ h₂)

end TopologyByExample.Forcing.CohenSymmetry
