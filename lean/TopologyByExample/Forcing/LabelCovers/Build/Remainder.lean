/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Build.Representation

/-!
# A decreasing sequence of traces

Suppose a sequence of labels covers a target label with error tending to zero.
If the overlaps with that target eventually decrease, a single label already
covers the target.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers.Build

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T S : ZFSet.{u}} {k j : ℕ}

theorem Code.label_tiny (ht : Code V T) (hs : Code V S) (h : label V T ⊆ label V S)
    (hle : k + 1 ≤ j) (hj : Tiny (zfNat j) S) : Tiny (zfNat k) T := by
  have hn : Null (T \ S) := by
    apply (ht.diff hs).empty.mp
    rw [label_diff ht hs]
    refine ZFSet.ext fun U ↦ iff_of_false ?_ (ZFSet.notMem_empty _)
    intro hm
    obtain ⟨hu, he⟩ := ZFSet.mem_sdiff.mp hm
    exact he (h hu)
  obtain ⟨N, hN⟩ := tiny_iff.mp hj
  have hs' : Tiny (zfNat (k + 1)) S := tiny_iff.mpr
    ⟨N, fun n hn ↦ lt_of_lt_of_le (hN n hn) (dyad_mono hle)⟩
  refine ((hn _ (zfNat_mem_omega (k + 1))).union hs').mono fun s hs ↦ ?_
  simp only [ZFSet.mem_union, ZFSet.mem_sdiff]
  tauto

theorem Code.decreasing (ht : Code V T) {U : ℕ → ZFSet.{u}} {L : ℕ} (hu : ∀ n, Code V (U n))
    (he : ∀ n, Tiny (zfNat (n + 2)) (T \ U n))
    (hm : ∀ n ≥ L, ∀ x ∈ label V T, x ∈ label V (U (n + 1)) → x ∈ label V (U n)) :
    label V T ⊆ label V (U L) := by
  have hs (n : ℕ) (hn : L ≤ n) : label V (T \ U L) ⊆ label V (T \ U n) := by
    rw [label_diff ht (hu L), label_diff ht (hu n)]
    intro x hx
    obtain ⟨ha, hb⟩ := ZFSet.mem_sdiff.mp hx
    refine ZFSet.mem_sdiff.mpr ⟨ha, ?_⟩
    induction n, hn using Nat.le_induction with
    | base => exact hb
    | succ m hm' ih => exact fun hx ↦ ih (hm m hm' x ha hx)
  have hd := ht.diff (hu L)
  have hn : Null (T \ U L) := by
    intro k hk
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
    exact hd.label_tiny (ht.diff (hu (L + m))) (hs _ (Nat.le_add_right _ _)) (by omega)
      (he (L + m))
  have hb := hd.empty.mpr hn
  rw [label_diff ht (hu L)] at hb
  intro x hx
  by_contra h
  exact ZFSet.notMem_empty x (hb ▸ ZFSet.mem_sdiff.mpr ⟨hx, h⟩)

end TopologyByExample.Forcing.LabelCovers.Build
