/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RowBounds.Extension

/-!
# Preparations for assigning a large test value

Fill the delays for the finitely many children of old upper bounds.
Any sufficiently late test will now be allowed against all of them.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

noncomputable section

universe u

namespace TopologyByExample.Forcing.RowBounds

open TransitiveModel

variable {κ e i p q n : ZFSet.{u}}

/-- Prepare a test by excluding its position from the old table and
exempting all old upper bounds from comparison at that position. -/
def Prepared (e i n p q : ZFSet.{u}) :=
  (∀ w, cell i n (zfNat 0) w ∉ p) ∧ ∀ ⦃s k c⦄, cell s k (zfNat 1) c ∈ p →
    k ∈ ZFSet.omega → Excused e q i n s k

private theorem fill_delays (h : Body κ e p) (hi : i ∈ κ)
    {A : Set ZFSet.{u}} (hf : A.Finite) (ha : ∀ z ∈ A, z ∈ κ) :
    ∃ q, Body κ e q ∧ p ⊆ q ∧
      ∀ z ∈ A, ∃ w ∈ ZFSet.omega, cell i z (zfNat 2) w ∈ q := by
  induction A, hf using Set.Finite.induction_on with
  | empty => exact ⟨p, h, fun _ h ↦ h, fun _ hz ↦ hz.elim⟩
  | @insert x A _ _ ih =>
    obtain ⟨q, hq, hpq, hq'⟩ := ih fun _ hz ↦ ha _ (.inr hz)
    obtain ⟨r, hr, hqr, hw⟩ := hq.extend hi (ha _ (.inl rfl)) (zfNat_mem_omega 2)
    refine ⟨r, hr, fun _ hz ↦ hqr (hpq hz), fun z hz ↦ ?_⟩
    rcases hz with rfl | hz
    · exact hw
    obtain ⟨w, hw, hw'⟩ := hq' _ hz
    exact ⟨w, hw, hqr hw'⟩

theorem System.prepare {V : Set ZFSet.{u}} [TransitiveModel V] (S : System V)
    (hp : Body (aleph2In V) S.e p) (hi : i ∈ aleph2In V)
    {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega) :
    ∃ q, Body (aleph2In V) S.e q ∧ p ⊆ q ∧ ∃ n ∈ ZFSet.omega, m ∈ n ∧
      Prepared S.e i n p q := by
  let A := {z | ∃ s k c, cell s k (zfNat 1) c ∈ p ∧ k ∈ ZFSet.omega ∧
    z = apply S.e (ZFSet.pair s k)}
  have hf : A.Finite := by
    refine finite_of_relation hp.finite (fun y z ↦ ∃ s k c, y = cell s k (zfNat 1) c ∧
      z = apply S.e (ZFSet.pair s k)) ?_ ?_
    · rintro _ _ _ _ ⟨s, k, c, rfl, rfl⟩ ⟨s', k', c', he, rfl⟩
      obtain ⟨rfl, rfl, -, -⟩ := cell_inj.mp he
      rfl
    rintro _ ⟨s, k, c, hc, _, rfl⟩
    exact ⟨_, hc, s, k, c, rfl, rfl⟩
  have hA : ∀ z ∈ A, z ∈ aleph2In V := by
    rintro _ ⟨s, k, c, hc, hk, rfl⟩
    exact S.at_mem (hp.data hc).1 hk
  obtain ⟨q, hq, hpq, hd⟩ := fill_delays hp hi hf hA
  obtain ⟨n, hn, hm', hb⟩ := table_bound hq.finite hm
  refine ⟨q, hq, hpq, n, hn, hm', fun _ hw ↦ ZFSet.mem_irrefl _ ((hb (hpq hw)).1 hn),
    fun s k c hc hk ↦ ?_⟩
  obtain ⟨w, hw, hw'⟩ := hd _ ⟨s, k, c, hc, hk, rfl⟩
  have hkn := (hb (hpq hc)).1 hk
  exact .inr ⟨fun he ↦ ZFSet.mem_irrefl _ (he ▸ hkn), w, hw, hw',
    ZFSet.mem_asymm ((hb hw').2 hw)⟩

end TopologyByExample.Forcing.RowBounds

end
