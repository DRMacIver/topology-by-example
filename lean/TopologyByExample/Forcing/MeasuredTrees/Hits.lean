/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.ServeHit
public import TopologyByExample.Forcing.MeasuredTrees.Tables

/-!
# Scheduling the tables to catch

Use the two coordinates of a natural number to index a table and a
threshold. The demand that a condition hit its table above this threshold
is arithmetic in the ambient model. A front of such decisions lets every
stronger condition reach a hit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.MeasuredTrees

open Forcing Forcing.TransitiveModel Forcing.PartitionTight Forcing.RandomGuess

variable {W : Set ZFSet.{u}} [TransitiveModel W] {N q : ZFSet.{u}}
  {M : CTM.{u}} {hw : M.carrier ⊆ W} {T : TestSystem.{u}}

/-- Every front witnessing a conjunction gives a front for each conjunct. -/
theorem Front.weaken {A : ℕ → Str → ℝ} {F G : ℕ → Prop} {m : Str → ℝ}
    (h : Front A F m) (hf : ∀ i, F i → G i) : Front A G m := by
  obtain ⟨b, L, hL⟩ := h
  refine ⟨b, L, fun t ht hm ↦ ?_⟩
  obtain ⟨i, hi, h', ha⟩ := hL t ht hm
  exact ⟨i, hi, hf i h', ha⟩

namespace Numbering

variable (e : Numbering W (N ∩ (measured hw).P))
  (a : Numbering W (ZFSet.sep (Table (measured hw) ZFSet.omega T.B T.U) N))

/-- A hit on a numbered table is arithmetic in the ambient model. -/
theorem ar_hits (hN : N ∈ W) (hi : T.IsIn W) :
    Ar (reals W) fun p : ℕ × ℕ ↦
      Hits T (a.x p.1.unpair.1) p.1.unpair.2 (e.x p.2) := by
  have he := e.mem
  have ha := a.mem
  have hb := hi.hit
  have ho := omega_mem (M := W)
  have h := arithClosed_reals (V := W)
  have hr := ar_three (W := W) (R := fun n k j ↦ ∃ t ∈ N, ZFSet.pair n t ∈ a.graph ∧
    ∃ p ∈ N, ZFSet.pair j p ∈ e.graph ∧ ∃ m ∈ ZFSet.omega, m ∉ k ∧ ∃ b ∈ T.hit,
      ZFSet.pair p (ZFSet.pair m b) ∈ t) (by zfdef)
  refine (hr.comp h (f := fun p : ℕ × ℕ ↦ (p.1.unpair.1, p.1.unpair.2, p.2))
    (by arith h [Primrec.unpair])).of_iff fun p ↦ ?_
  simp only [exists_mem_omega, zfNat_mem_iff, not_lt]
  refine ⟨fun ⟨D, _, hd, u, _, hu, h'⟩ ↦ ?_, fun h' ↦
    ⟨_, (ZFSet.mem_sep.mp (a.hit _)).1, a.pair _, _, e.inN _, e.pair _, h'⟩⟩
  rw [a.eq hd, e.eq hu]
  exact h'

/-- Each hit becomes dense below a condition with fronts for all the tables. -/
theorem hits_of_front (hf : ∀ n : ℕ,
    Front e.A (Hits T (a.x n.unpair.1) n.unpair.2 ∘ e.x) (mass q)) :
    ∀ t ∈ N, Table (measured hw) ZFSet.omega T.B T.U t →
      ∀ r, (measured hw).Le r q → ∀ k, ∃ w, (measured hw).Le w r ∧ Hits T t k w := by
  intro t ht htt r hr k
  obtain ⟨i, rfl⟩ := a.surj (ZFSet.mem_sep.mpr ⟨ht, htt⟩)
  have h := hf (Nat.pair i k)
  rw [Nat.unpair_pair] at h
  obtain ⟨b, L, hL⟩ := h
  obtain ⟨t, ht, he⟩ := exists_level hr.mem_left L
  have hs := ((measured_le hw).mp hr).2.2
  obtain ⟨j, -, ⟨n, hn, z, hz, h'⟩, hu⟩ := hL t he.ge (hs ht)
  have hl : BelowAt r t (e.x j) := fun s h h' ↦ hu s h (hs h')
  obtain ⟨w, _, hw, hwj⟩ := hl.compat hr.mem_left ht (e.inP j)
  exact ⟨_, hw, n, hn, _, hz, htt.down hwj h'⟩

end Numbering

end TopologyByExample.MeasuredTrees
