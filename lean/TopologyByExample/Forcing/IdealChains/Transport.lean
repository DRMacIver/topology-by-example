/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.IdealChains.Mirror

/-!
# Transporting a lower bound

Suppose a run in the first model has visited the rows of every table in a prescribed
collection arbitrarily late. If each promise in the second model is served by one
of those tables, the image of the run has a lower bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomTrees.IdealChains

open TransitiveModel PPointLimit TreePoset


variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {V' : Set ZFSet.{u}} [TransitiveModel V'] {U U' A E E' N L : ZFSet.{u}}
  {v v' f : ZFSet.{u} → ZFSet.{u}}

/-- It is enough to have all the tables for the target model among the requests of
the run in the first one. -/
theorem Mirror.exists_lower (h : Mirror V V' U U' f)
    (hv : View A E U v) (hv' : View A E' U' v') (hf : ∀ σ ∈ A, f (v σ) = v' σ)
    (hA : A ∈ V) (hE : E ∈ V) (hN : N ∈ V)
    (ht : ∀ F Y, ZFSet.pair F Y ∈ U' → ZFSet.pair F Y ∈ promises V' →
      ∃ T ∈ N, Serves V' U' F Y A E' T)
    {x S : ℕ → ZFSet.{u}} (hL : L ∈ V')
    (hl : ∀ p, p ∈ L ↔ ∃ n, p = f (ZFSet.pair (x n) (S n)))
    (hc : ∀ n, ZFSet.pair (x n) (S n) ∈ idealConds V ∩ U)
    (hx : ∀ n, x n ⊆ x (n + 1)) (hs : ∀ n, S n ⊆ S (n + 1))
    (hk : ∀ T ∈ N, ∀ a : ℕ, ∃ n ≥ a,
      (∃ B, Mask V U B ∧ Row A E U T (ZFSet.pair (x n) (S n)) B) →
      ∃ B, Mask V U B ∧ Row A E U T (ZFSet.pair (x n) (S n)) B ∧
        ∀ m, ∀ z ∈ x m, z ∈ B → z ∈ x n) :
    ∃ q ∈ idealConds V', ∀ p ∈ L, CondLe q p := by
  have hu n := (ZFSet.mem_inter.mp (hc n)).2
  have hl' p : p ∈ L ↔ ∃ n, p = ZFSet.pair (f (x n)) (f (S n)) := by
    rw [hl]
    exact exists_congr fun n ↦ by rw [h.pair (hu n)]
  have hu' n : ZFSet.pair (f (x n)) (f (S n)) ∈ U' := h.pair (hu n) ▸ h.maps (hu n)
  have hc' n : ZFSet.pair (f (x n)) (f (S n)) ∈ idealConds V' :=
    h.pair (hu n) ▸ h.cond (hu n) (ZFSet.mem_inter.mp (hc n)).1
  have hs' n : f (S n) ⊆ f (S (n + 1)) := by
    have hle := h.le (hu (n + 1)) (hu n) (condLe_pair.mpr ⟨hx n, hs n⟩)
    rw [h.pair (hu n), h.pair (hu (n + 1))] at hle
    exact (condLe_pair.mp hle).2
  obtain ⟨X, Z, hq, -, hle, -⟩ := IdealChains.exists_lower h.right hL hl' hc' hu' hs'
    fun F Y hd hFY a hh ↦ by
      obtain ⟨T, hT, hr⟩ := ht _ _ hd hFY
      obtain ⟨n, hn, hget⟩ := hk _ hT a
      obtain ⟨B', hb, hr', hrB⟩ := hr _ (hu' n) (hc' n)
      obtain ⟨hb', hpr⟩ := (responds_iff hb hFY).mp hr'
      rw [← h.pair (hu n)] at hrB
      obtain ⟨B, -, hrow, ha⟩ := hget (h.exists_row hv hv' hf hA hE (trans hN hT) (hu n) hb' hrB)
      refine ⟨n, B', hpr (hh n hn), fun m z hz hzb ↦ ?_⟩
      obtain ⟨τ, hτ, rfl⟩ := (hv'.image _).mp (hb'.sub hzb)
      rw [← hf τ hτ] at hz hzb ⊢
      have hτu := hv.maps hτ
      have hτB := (Mirror.row_iff hv hv' hf (hu n) hrow hrB hτu).mpr hzb
      exact (h.mem hτu (h.left.unpair (hu n)).1).mp
        (ha _ _ ((h.mem hτu (h.left.unpair (hu m)).1).mpr hz) hτB)
  refine ⟨_, hq, fun p hp ↦ ?_⟩
  obtain ⟨n, rfl⟩ := (hl' _).mp hp
  exact hle n

end TopologyByExample.Forcing.RandomTrees.IdealChains
