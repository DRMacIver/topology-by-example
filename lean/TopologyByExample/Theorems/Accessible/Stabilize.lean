/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Accessible.System
import Mathlib.Data.Set.Finite.Powerset
import Mathlib.Data.Set.Finite.Lattice

/-!
# Stabilizing both traces

All bonding walks ending at a fixed stage have a common finite
range bound. By the infinite pigeonhole principle, on an infinite
subfamily both traces stabilize. We keep the subfamily to make
the same choice again one stage later.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Accessible

private theorem infinite_fiber {α : Type*} {J : Set ℕ} {T : Set α}
    (hJ : J.Infinite) (hT : T.Finite) (f : ℕ → α) (hf : ∀ n ∈ J, f n ∈ T) :
    ∃ K ⊆ J, K.Infinite ∧ ∀ i ∈ K, ∀ j ∈ K, f i = f j := by
  let A (x : α) := {n ∈ J | f n = x}
  have hh : ∃ x ∈ T, (A x).Infinite := by
    by_contra! h
    refine hJ ((hT.biUnion (t := A) h).subset ?_)
    exact fun n hn ↦ mem_iUnion₂.mpr ⟨f n, hf n hn, hn, rfl⟩
  obtain ⟨x, _, hx⟩ := hh
  exact ⟨A x, fun _ h ↦ h.1, hx, fun _ hi _ hj ↦ hi.2.trans hj.2.symm⟩

private theorem stabilize {J : Set ℕ} (hj : J.Infinite) (f : ℕ → ℕ → ℤ) {N : ℕ}
    (hf : ∀ j ∈ J, ∀ i, (f j i).natAbs ≤ N) :
    ∃ K ⊆ J, K.Infinite ∧ ∀ i ∈ K, ∀ j ∈ K, trace (f i) = trace (f j) := by
  let B := Icc (-(N : ℤ)) (N : ℤ)
  have hb : B.Finite := finite_Icc _ _
  refine infinite_fiber hj hb.powerset.powerset (fun j ↦ trace (f j)) ?_
  rintro j hj' _ ⟨i, rfl⟩ _ hz
  obtain ⟨k, _, rfl⟩ := seen_iff.mp hz
  have := hf j hj' k
  exact ⟨by omega, by omega⟩

variable {X : Type*} [MetricSpace X] {p : X}

theorem System.thin (S : System p) (a d : ℕ) {J : Set ℕ} (hJ : J.Infinite) :
    ∃ b ∈ J, a < b ∧ d ≤ b ∧ ∃ K : Set ℕ, K.Infinite ∧
      ∀ c ∈ K, c ∈ J ∧ b < c ∧ Parallel (S.bond a b) (S.bond a c) := by
  have hj := hJ.sdiff (finite_Iic (max a d))
  have hh (n : ℕ) (hn : n ∈ J \ Iic (max a d)) : a < n ∧ d ≤ n := by
    have := not_le.mp (show ¬ n ≤ max a d from hn.2)
    omega
  obtain ⟨K, hk, hk', hL⟩ := stabilize hj (fun b ↦ left (S.bond a b))
    (N := (S.frame a).size) (fun j h i ↦ S.bond_bound (hh j h).1 _)
  obtain ⟨M, hm, hm', hR⟩ := stabilize hk' (fun b ↦ right (S.bond a b))
    (N := (S.frame a).size) (fun j h i ↦ S.bond_bound (hh j (hk h)).1 _)
  obtain ⟨b, hb⟩ := hm'.nonempty
  have hb' := hk (hm hb)
  exact ⟨b, hb'.1, (hh b hb').1, (hh b hb').2, M \ Iic b, hm'.sdiff (finite_Iic b),
    fun c hc ↦ ⟨(hk (hm hc.1)).1, not_le.mp hc.2, hL b (hm hb) c (hm hc.1), hR b hb c hc.1⟩⟩

/-- A contour chosen at a fixed old frame and a family of later stages
on which both traces are already stable. -/
structure Pending (S : System p) where
  /-- The original frame index. -/
  a : ℕ
  /-- Index giving the contour. -/
  b : ℕ
  /-- Strict increase. -/
  lt : a < b
  /-- The family of admissible later stages. -/
  later : Set ℕ
  /-- No upper bound on the next choice. -/
  infinite : later.Infinite
  /-- Every later stage retains the traces at the original frame. -/
  stable : ∀ c ∈ later, b < c ∧ Parallel (S.bond a b) (S.bond a c)
  /-- The chosen contour. -/
  t : ℤ → ℤ
  /-- Genuine lengths on the left and right. -/
  l : ℕ
  /-- Genuine length on the right. -/
  r : ℕ
  /-- Both legs are contours. -/
  shape : Shape t l r
  /-- The contour has the required traces. -/
  parallel : Parallel t (S.bond a b)

theorem pending_exists (S : System p) (a : ℕ) {J : Set ℕ} (hJ : J.Infinite) :
    ∃ P : Pending S, P.a = a ∧ P.b ∈ J := by
  obtain ⟨b, hb, hab, _, K, hk, hp⟩ := S.thin a 0 hJ
  obtain ⟨t, l, r, ht, he⟩ := exists_shape (S.walk a b) (S.bond_bound hab)
  exact ⟨⟨a, b, hab, K, hk, fun c hc ↦ (hp c hc).2, t, l, r, ht, he⟩, rfl, hb⟩

end TopologyByExample.Accessible
