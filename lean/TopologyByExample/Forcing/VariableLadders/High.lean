/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Initial
import TopologyByExample.Forcing.Definability.Choice

/-!
# Clearing all the thresholds below a countable ordinal

Use the countable initial part of ladder uniformisation for the colouring
given by the thresholds themselves. Increasing the answer by one makes each
new value high enough.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open Filter

namespace Edges

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Edges.{u}} {β : ZFSet.{u}}

theorem Valid.colour (h : D.Valid V) : Colour (aleph1In V) D.F := by
  refine ⟨fun z hz ↦ ?_, fun _ _ _ _ _ _ _ _ ↦ (isFunction_of_isFunc h.thresholds).2 _ _ _⟩
  obtain ⟨y, hy, k, hk, rfl⟩ := ZFSet.mem_prod.mp (h.thresholds.1 hz)
  obtain ⟨e, he, i, hi, rfl⟩ := ZFSet.mem_prod.mp hy
  exact ⟨e, h.sub he, i, hi, k, hk, rfl⟩

theorem Valid.high (h : D.Valid V) (hβ : β ∈ aleph1In V) :
    ∃ g ∈ V, ZFSet.IsFunc β ZFSet.omega g ∧ ∀ e ∈ D.E,
      ∀ᶠ i in atTop, D.tip e (zfNat i) ∈ β →
        D.cut e (zfNat i) ∈ apply g (D.tip e (zfNat i)) := by
  have h0 := empty_mem V
  have hg : Good (aleph1In V) D.E D.L ∅ :=
    ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
     fun _ _ _ _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim,
     fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim,
     fun _ _ _ ⟨_, _, _, _, h⟩ ↦ (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨p, hp, hgp, -, -, -, htot, -⟩ := exists_extend h.toSystem h0 hg hβ
    (fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim)
    (singleton_mem h.cuts) (isCountableIn_singleton h.cuts)
    (fun _ hf ↦ ZFSet.mem_singleton.mp hf ▸ h.colour)
    (fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim)
    h0 (Set.Subsingleton.finite fun _ hx ↦ (ZFSet.notMem_empty _ hx).elim)
    (fun _ h ↦ (ZFSet.notMem_empty _ h).elim) (fun _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim)
  have hd (y) (hy : y ∈ β) := htot D.F (ZFSet.mem_singleton.mpr rfl) y hy
  have hF := h.cuts
  obtain ⟨g, hgm, hgf, hs⟩ := exists_selector_of_definable (trans aleph1In_mem hβ) omega_mem
    (P := fun y v ↦ ∃ k ∈ ZFSet.omega, cell D.F y k ∈ p ∧ k ∈ v)
    (by zfdef) fun y hy ↦ by
      obtain ⟨k, hk, hx⟩ := hd y hy
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
      exact ⟨_, zfNat_mem_omega (n + 1), _, zfNat_mem_omega n, hx, zfNat_mem_iff.mpr n.lt_succ_self⟩
  refine ⟨g, hgm, hgf, fun e he ↦ ?_⟩
  have ho := isOrdinal_aleph1In.mem hβ
  by_cases hsub : e ⊆ β
  · have hall (y) (hy : y ∈ e) := hd y (hsub hy)
    have hx := h.tip_lt he (zfNat_mem_omega 0)
    obtain ⟨k, hk, hguess⟩ := hgp.guess D.F e he ⟨_, hx, hall _ hx⟩ hall
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
    filter_upwards [eventually_gt_atTop n] with i hn hy
    have hi := zfNat_mem_omega.{u} i
    have hc := h.cut_nat he hi
    have hu := hguess _ hi ((isOrdinal_omega.mem hi).subset_of_mem (zfNat_mem_iff.mpr hn))
      _ (h.tip_lt he hi) (h.tip_pair he hi) _ hc
      (pair_apply_mem_of_isFunc h.thresholds (ZFSet.pair_mem_prod.mpr ⟨he, hi⟩))
    obtain ⟨v, hv, hpv, hg⟩ := hs _ hy
    rw [hgp.uniq _ _ (isOrdinal_aleph1In.subset_of_mem hβ hy) _ hc _ hv hu hpv]
    exact hg
  · have hb : β ∈ e := by
      rcases ho.mem_trichotomous (isOrdinal_aleph1In.mem (h.sub he)) with h | h | h
      · exact h
      · exact (hsub (h ▸ fun _ hx ↦ hx)).elim
      · exact (hsub (ho.subset_of_mem h)).elim
    filter_upwards [h.cofinal he hb] with i hi hy
    exact (ZFSet.mem_asymm hi hy).elim

end Edges

end TopologyByExample.Forcing.VariableLadders
