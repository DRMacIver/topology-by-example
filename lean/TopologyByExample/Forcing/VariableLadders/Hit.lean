/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Increasing

/-!
# Successful requests along the ladder

Whenever the predicted relation has tuples arbitrarily far above
the current beginning, the repeated task supplies one with the
prescribed tip and threshold. Its final bound is passed at the
next position.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

namespace Decoded

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {d b π F e i s x j m k n : ZFSet.{u}} {D : Edges.{u}}
variable (h : Decoded V d b π F D)

include h

theorem history (he : e ∈ D.E) (hi : i ∈ ZFSet.omega)
    (hs : apply (apply F e) i = request s x j m) : D.past e i = s := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
  induction n generalizing s x j m with
  | zero =>
    obtain ⟨rfl, -, -, -⟩ := request_inj.mp (hs.symm.trans (h.path _ he).1)
    exact (h.valid.past_image he (zfNat_mem_omega 0)).unique (ImageOf.empty _)
  | succ n ih =>
    obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hu, _, _, _, _, _, _, hv, -⟩ :=
      (h.path _ he).2.1 _ (zfNat_mem_omega n)
    obtain ⟨rfl, rfl, rfl, rfl⟩ := request_inj.mp (hs.symm.trans hv)
    obtain ⟨_, _, hr⟩ := h.reads _ he _ (zfNat_mem_omega n)
    obtain ⟨-, htip, hcut, -⟩ := request_inj.mp (hv.symm.trans hr)
    rw [← ih (zfNat_mem_omega n) hu, htip, hcut]
    exact (h.valid.past_image he (zfNat_mem_omega (n+1))).unique
      (h.valid.past_image he (zfNat_mem_omega n)).succ

theorem hit (he : e ∈ D.E) (hk : k ∈ e) (hn : n ∈ ZFSet.omega) :
    ∃ i ∈ ZFSet.omega, n ∈ i ∧ ∃ γ ∈ e,
      (∃ x ∈ e, ∃ j ∈ ZFSet.omega, ∃ m ∈ e, γ ∈ x ∧ Guessed d b π e k (D.past e i) x j m) →
        ∃ m ∈ D.tip e (insert i i), Guessed d b π e k (D.past e i) (D.tip e i) (D.cut e i) m := by
  obtain ⟨i, hi, hn, ht⟩ := (h.path _ he).2.2 _ (ZFSet.pair_mem_prod.mpr ⟨hk, hk⟩) _ hn
  obtain ⟨_, _, _, _, hw, _, _, _, _, _, _, _, _, hs, y, _, l, _, v, _, hz, _, _, _, γ, hγ, hg⟩ :=
    ht
  obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp hw
  obtain ⟨_, _, hr⟩ := h.reads _ he _ hi
  obtain ⟨-, hy, hl, -⟩ := request_inj.mp (hz.symm.trans hr)
  have hi' : insert i i ∈ ZFSet.omega := by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
    exact zfNat_mem_omega (n+1)
  refine ⟨i, hi, hn, γ, hγ, ?_⟩
  rw [h.history he hi hs, ← hy, ← hl]
  exact fun h' ↦ ⟨v, (h.next he hi' hz).2, hg h'⟩

end Decoded

end TopologyByExample.Forcing.VariableLadders
