/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerCardinals
public import TopologyByExample.OpenProblems.Resolved.MillerUltrafilters

/-!
# Finite blocks for a free ultrafilter

In the Miller model no free ultrafilter has arbitrarily sparse members.
Choose consecutive finite blocks so that skipping a block gives the required
separation. If a large set met each block at most once, restricting to one
parity would give the forbidden sparse member.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.MillerSparse

open Set Filter SelectionPrinciples OpenProblems.Resolved.MillerUltrafilters

/-- The map `d` labels finite blocks and `L` bounds each block.
Every member of the ultrafilter hits some arbitrarily late block twice. -/
structure Blocks (p : Ultrafilter ℕ) where
  /-- Index of the block to which a number belongs. -/
  d : ℕ → ℕ
  /-- Strict upper bound on the numbers in a block. -/
  L : ℕ → ℕ
  /-- The bound controls every number of its block. -/
  bound : ∀ n, n < L (d n)
  /-- Every large set contains two distinct members of one arbitrarily late block. -/
  double : ∀ A ∈ p, ∀ k, ∃ m ∈ A, ∃ n ∈ A, m < n ∧ k ≤ d m ∧ d m = d n

/-- Every free ultrafilter in the Miller model admits a partition into such blocks. -/
theorem blocks (h : MillerPrinciples) {p : Ultrafilter ℕ} (hp : (p : Filter ℕ) ≤ cofinite) :
    Nonempty (Blocks p) := by
  classical
  have hs := not_sparse h.1 h.2.1 h.2.1.lt_dominatingNumber.ne' hp
  unfold Sparse at hs
  push Not at hs
  obtain ⟨g, hg⟩ := hs
  let step (m : ℕ) := max m ((Finset.range m).sup g) + 1
  let a (k : ℕ) := step^[k] 0
  have ha (k : ℕ) : a (k + 1) = step (a k) := Function.iterate_succ_apply' step k 0
  have hmono : StrictMono a := strictMono_nat_of_lt_succ fun k ↦ by
    rw [ha]
    unfold step
    omega
  have ex (n : ℕ) : ∃ k, n < a (k + 1) :=
    ⟨n, (Nat.lt_succ_self n).trans_le hmono.le_apply⟩
  let d (n) := Nat.find (ex n)
  have hd (n) : n < a (d n + 1) := Nat.find_spec (ex n)
  have hd' (n k : ℕ) (h : k ≤ d n) : a k ≤ n := by
    cases k with
    | zero => exact Nat.zero_le _
    | succ k => exact not_lt.mp (Nat.find_min (ex n) (show k < d n from h))
  let S (i : ℕ) := {n | d n % 2 = i}
  have hu : S 0 ∪ S 1 ∈ p := mem_of_superset (univ_mem (f := (p : Filter ℕ))) fun n _ ↦
    Nat.mod_two_eq_zero_or_one (d n)
  obtain ⟨i, hi⟩ : ∃ i, S i ∈ p :=
    (Ultrafilter.union_mem_iff.mp hu).elim (fun h ↦ ⟨0, h⟩) (fun h ↦ ⟨1, h⟩)
  refine ⟨⟨d, fun k ↦ a (k + 1), hd, fun A hA k ↦ ?_⟩⟩
  have ht : Ici (a k) ∈ p := hp (by rw [Nat.cofinite_eq_atTop]; exact Ici_mem_atTop _)
  obtain ⟨m, ⟨hm, hm', hm''⟩, n, ⟨hn, hn', _⟩, hmn, hgm⟩ :=
    hg (A ∩ (S i ∩ Ici (a k))) (inter_mem hA (inter_mem hi ht))
  have hkm : k ≤ d m := by
    by_contra! h
    exact (hd m).not_ge ((hmono.monotone (show d m + 1 ≤ k from h)).trans hm'')
  have hle : d m ≤ d n := by
    by_contra! h
    exact (hd n).not_ge ((hd' m _ h).trans hmn.le)
  refine ⟨m, hm, n, hn, hmn, hkm, hle.eq_or_lt.resolve_right fun hlt ↦ ?_⟩
  change d m % 2 = i at hm'
  change d n % 2 = i at hn'
  have h2 := hd' n (d m + 1 + 1) (by omega)
  have h3 : g m ≤ (Finset.range (a (d m + 1))).sup g :=
    Finset.le_sup (Finset.mem_range.mpr (hd m))
  rw [ha (d m + 1)] at h2
  unfold step at h2
  omega

end TopologyByExample.Forcing.MillerSparse
