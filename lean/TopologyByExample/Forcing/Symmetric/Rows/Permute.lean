/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.Rows.Distinct
public import TopologyByExample.Forcing.Poset.Involution
public import TopologyByExample.Forcing.Model.Expressions

/-!
# Permuting two rows of the binary matrix

The swap and its action on conditions are definable in the ZF ground.
A fresh second row ensures that the new condition is compatible with
the original, even if the first row occurs in it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Symmetric.RowForcing

open TransitiveModel PosetAutomorphism

variable {M : Set ZFSet.{u}} [TransitiveZF M] {G : Set ZFSet.{u}}
  {i j n p : ZFSet.{u}}

open Classical in
/-- The transposition of two row indices. -/
def exchange (i j k : ZFSet.{u}) : ZFSet.{u} :=
  if k = i then j else if k = j then i else k

theorem exchange_left (i j : ZFSet.{u}) : exchange i j i = j := by simp [exchange]

theorem exchange_right (i j : ZFSet.{u}) : exchange i j j = i := by
  by_cases h : j = i <;> simp [exchange, h]

theorem exchange_twice (i j k : ZFSet.{u}) : exchange i j (exchange i j k) = k := by
  by_cases hi : k = i
  · rw [hi, exchange_left, exchange_right]
  by_cases hj : k = j
  · rw [hj, exchange_right, exchange_left]
  simp [exchange, hi, hj]

theorem exchange_mem {k I : ZFSet.{u}} (hi : i ∈ I) (hj : j ∈ I)
    (hk : k ∈ I) : exchange i j k ∈ I := by
  unfold exchange
  split
  · exact hj
  · split <;> assumption

/-- The action on an individual assignment. -/
def change (i j z : ZFSet.{u}) :=
  ZFSet.pair (ZFSet.pair (exchange i j (pairLeft (pairLeft z))) (pairRight (pairLeft z)))
    (pairRight z)

theorem change_bit (i j k m b : ZFSet.{u}) :
    change i j (ZFSet.pair (ZFSet.pair k m) b) =
      ZFSet.pair (ZFSet.pair (exchange i j k) m) b := by simp [change]

/-- Permute the first coordinates of a condition. -/
def permute (i j p : ZFSet.{u}) := imageOf p (change i j)

theorem permute_def (hi : i ∈ M) (hj : j ∈ M) :
    Definable2 M fun p q ↦ q = permute i j p := by
  unfold permute change exchange
  zfdef

theorem permute_mem (hi : i ∈ M) (hj : j ∈ M) (hp : p ∈ M) :
    permute i j p ∈ M := by
  unfold permute change exchange
  zfmem

variable (R : RowForcing M)

theorem entries (hp : p ∈ R.poset.P) {z : ZFSet.{u}} (hz : z ∈ p) :
    ∃ k ∈ R.I, ∃ m ∈ R.J, ∃ b ∈ zfNat 2, z = ZFSet.pair (ZFSet.pair k m) b := by
  obtain ⟨_, hx, b, hb, rfl⟩ := ZFSet.mem_prod.mp ((R.mem_iff.mp hp).2.1 hz)
  obtain ⟨k, hk, m, hm, rfl⟩ := ZFSet.mem_prod.mp hx
  exact ⟨k, hk, m, hm, b, hb, rfl⟩

theorem mem_permute {z : ZFSet.{u}} (hp : p ∈ R.poset.P) :
    z ∈ permute i j p ↔ ∃ k m b, ZFSet.pair (ZFSet.pair k m) b ∈ p ∧
      z = ZFSet.pair (ZFSet.pair (exchange i j k) m) b := by
  rw [permute, mem_imageOf]
  constructor
  · rintro ⟨w, hw, rfl⟩
    obtain ⟨k, _, m, _, b, _, rfl⟩ := R.entries hp hw
    exact ⟨k, m, b, hw, change_bit _ _ _ _ _⟩
  · rintro ⟨k, m, b, hw, rfl⟩
    exact ⟨_, hw, (change_bit _ _ _ _ _).symm⟩

theorem permute_condition (hi : i ∈ R.I) (hj : j ∈ R.I)
    (hp : p ∈ R.poset.P) : permute i j p ∈ R.poset.P := by
  obtain ⟨hm, hs, hf, hd⟩ := R.mem_iff.mp hp
  have h := permute_mem (trans R.rows_mem hi) (trans R.rows_mem hj) hm
  refine R.mem_iff.mpr ⟨h, ?_, ⟨?_, ?_⟩, ?_⟩
  · intro z hz
    obtain ⟨k, m, b, hw, rfl⟩ := (R.mem_permute hp).mp hz
    obtain ⟨hkm, hb⟩ := ZFSet.pair_mem_prod.mp (hs hw)
    obtain ⟨hk, hm⟩ := ZFSet.pair_mem_prod.mp hkm
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨exchange_mem hi hj hk, hm⟩, hb⟩
  · intro z hz
    obtain ⟨_, _, _, _, rfl⟩ := (R.mem_permute hp).mp hz
    exact ⟨_, _, rfl⟩
  · intro x y z hy hz
    obtain ⟨k, m, b, hw, he⟩ := (R.mem_permute hp).mp hy
    obtain ⟨l, n, c, ht, he'⟩ := (R.mem_permute hp).mp hz
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨hkl, rfl⟩ := ZFSet.pair_inj.mp he'
    obtain ⟨hk, rfl⟩ := ZFSet.pair_inj.mp hkl
    have h' := congrArg (exchange i j) hk
    rw [exchange_twice, exchange_twice] at h'
    subst l
    exact hf.2 _ _ _ hw ht
  · have hd' := dom_mem hm
    have hi' := trans R.rows_mem hi
    have hj' := trans R.rows_mem hj
    have hJ := R.cols_mem
    have hI := R.rows_mem
    refine R.conditions.transfer (dom_mem h) hd' hd
      (R := fun x y ↦ ∃ k ∈ R.I, ∃ m ∈ R.J, y = ZFSet.pair k m ∧
        x = ZFSet.pair (exchange i j k) m) (by unfold exchange; zfdef) ?_ ?_
    · intro x hx
      obtain ⟨b, hb⟩ := mem_dom.mp hx
      obtain ⟨k, m, c, hw, he⟩ := (R.mem_permute hp).mp hb
      obtain ⟨hk, hm⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hs hw)).1
      exact ⟨_, mem_dom.mpr ⟨c, hw⟩, k, hk, m, hm, rfl, (ZFSet.pair_inj.mp he).1⟩
    rintro _ _ _ _ _ _ ⟨_, _, _, _, rfl, rfl⟩ ⟨_, _, _, _, he, rfl⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rfl

theorem permute_twice (i j : ZFSet.{u}) (hp : p ∈ R.poset.P) :
    permute i j (permute i j p) = p := by
  have he : ∀ x ∈ p, change i j (change i j x) = x := by
    intro x hx
    obtain ⟨_, _, _, _, _, _, rfl⟩ := R.entries hp hx
    rw [change_bit, change_bit, exchange_twice]
  ext z
  simp only [permute, mem_imageOf]
  constructor
  · rintro ⟨_, ⟨x, hx, rfl⟩, rfl⟩
    rwa [he x hx]
  · exact fun hz ↦ ⟨_, ⟨z, hz, rfl⟩, (he z hz).symm⟩

theorem permute_bit (i j k m : ZFSet.{u}) :
    permute i j (bit k m) = bit (exchange i j k) m := by
  ext z
  simp [permute, bit, mem_imageOf, change_bit]

theorem exists_swap (hi : i ∈ R.I) (hj : j ∈ R.I) :
    ∃ π : PosetAutomorphism R.poset, ∀ p ∈ R.poset.P, apply π.fn p = permute i j p := by
  refine exists_of_involution _ _ (permute_def (trans R.rows_mem hi) (trans R.rows_mem hj))
    (fun _ ↦ R.permute_condition hi hj) (fun _ ↦ R.permute_twice i j) ?_ ?_
  · rw [R.top]
    ext z
    simp [permute, mem_imageOf]
  · intro p q hpq
    obtain ⟨hp, hq, hs⟩ := R.le_iff.mp hpq
    refine R.le_iff.mpr
      ⟨R.permute_condition hi hj hp, R.permute_condition hi hj hq, fun z hz ↦ ?_⟩
    obtain ⟨t, ht, rfl⟩ := mem_imageOf.mp hz
    exact mem_imageOf.mpr ⟨t, hs ht, rfl⟩

theorem swap_compat (hi : i ∈ R.I) (hj : j ∈ R.I)
    (hp : p ∈ R.poset.P) (hnew : j ∉ dom (dom p)) :
    R.poset.Compat (permute i j p) p := by
  refine R.compat (R.permute_condition hi hj hp) hp ?_
  intro u b c hb hc
  obtain ⟨k, m, _, hk, he⟩ := (R.mem_permute hp).mp hb
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  have hkj : k ≠ j := fun h ↦ hnew (h ▸ mem_dom.mpr ⟨m, mem_dom.mpr ⟨_, hk⟩⟩)
  have hki : k ≠ i := by
    intro h
    rw [h, exchange_left] at hc
    exact hnew (mem_dom.mpr ⟨m, mem_dom.mpr ⟨_, hc⟩⟩)
  rw [show exchange i j k = k by simp [exchange, hki, hkj]] at hc
  exact (R.mem_iff.mp hp).2.2.1.2 _ _ _ hk hc

end TopologyByExample.Forcing.Symmetric.RowForcing
