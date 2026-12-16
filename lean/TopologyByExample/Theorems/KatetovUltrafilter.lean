/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# Katětov's theorem on ultrafilters fixed by a self-map of `ℕ`

If a map `g : ℕ → ℕ` fixes an ultrafilter `U` (`U.map g = U`), then `g n = n` for `U`-almost all `n`
(`TopologyByExample.KatetovUltrafilter.fixed_mem`). Otherwise `g` moves `U`-almost every point
downwards or `U`-almost every point upwards. In each case a parity colouring of `ℕ` (of the
length of a descending chain, or of the index of a block of an increasing sequence of blocks) is
changed by `g` at `U`-almost every point, which is impossible since `U.map g = U`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.KatetovUltrafilter

variable {U : Ultrafilter ℕ} {g : ℕ → ℕ}

/-- If `g` fixes `U`, then `g` cannot change a two-colouring at `U`-almost every point. -/
theorem false_of_colouring (hU : U.map g = U) {W : Set ℕ} (hW : W ∈ U) (c : ℕ → Bool)
    (hc : ∀ n ∈ W, c (g n) ≠ c n) : False := by
  have key : ∀ b : Bool, {n | c n = b} ∈ U → False := fun b h ↦ by
    have h2 : g ⁻¹' {n | c n = b} ∈ U := by
      have : {n | c n = b} ∈ U.map g := by rw [hU]; exact h
      exact Ultrafilter.mem_map.1 this
    obtain ⟨n, ⟨hnW, hn1⟩, hn2⟩ := Ultrafilter.nonempty_of_mem (inter_mem (inter_mem hW h) h2)
    simp only [mem_ofPred_eq, mem_preimage] at hn1 hn2
    exact hc n hnW (hn2.trans hn1.symm)
  rcases U.mem_or_compl_mem {n | c n = true} with h | h
  · exact key true h
  · exact key false (by
      convert h using 1
      ext n
      simp)

/-- The length of the descent of `n` along `g` while the measure `μ` decreases. -/
def descLen (g μ : ℕ → ℕ) (n : ℕ) : ℕ :=
  if h : μ (g n) < μ n then descLen g μ (g n) + 1 else 0
termination_by μ n
decreasing_by exact h

/-- One step of descent. -/
theorem descLen_of_lt {μ : ℕ → ℕ} {n : ℕ} (h : μ (g n) < μ n) :
    descLen g μ n = descLen g μ (g n) + 1 := by
  rw [descLen]
  simp only [h, ↓reduceDIte]

/-- If `g` fixes `U`, it cannot decrease a measure at `U`-almost every point. -/
theorem false_of_decreasing (hU : U.map g = U) {W : Set ℕ} (hW : W ∈ U) (μ : ℕ → ℕ)
    (hμ : ∀ n ∈ W, μ (g n) < μ n) : False := by
  refine false_of_colouring hU hW (fun n ↦ (descLen g μ n).bodd) fun n hn ↦ ?_
  simp only [descLen_of_lt (hμ n hn), Nat.bodd_succ]
  cases (descLen g μ (g n)).bodd <;> simp

/-- The block endpoints: every `i < b k` has `g i < b (k + 1)`. -/
def blocks (g : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => blocks g k + 1 + ∑ i ∈ Finset.range (blocks g k), g i

/-- Each block endpoint is smaller than the next. -/
theorem blocks_succ_gt (k : ℕ) : blocks g k < blocks g (k + 1) := by
  simp only [blocks]
  omega

/-- The block endpoints are strictly increasing. -/
theorem blocks_mono : StrictMono (blocks g) := strictMono_nat_of_lt_succ blocks_succ_gt

/-- The `k`-th block endpoint is at least `k`. -/
theorem le_blocks (k : ℕ) : k ≤ blocks g k := blocks_mono.le_apply

/-- A point before the `k`-th block endpoint is sent before the next one. -/
theorem apply_lt_blocks {i k : ℕ} (hi : i < blocks g k) : g i < blocks g (k + 1) := by
  have : g i ≤ ∑ j ∈ Finset.range (blocks g k), g j :=
    Finset.single_le_sum (fun _ _ ↦ Nat.zero_le _) (Finset.mem_range.2 hi)
  simp only [blocks]
  omega

/-- Every natural number lies before some block endpoint. -/
theorem exists_lt_blocks (n : ℕ) : ∃ k, n < blocks g (k + 1) :=
  ⟨n, (le_blocks n).trans_lt (blocks_succ_gt n)⟩

/-- The index of the block containing `n`. -/
def blockOf (g : ℕ → ℕ) (n : ℕ) : ℕ := Nat.find (exists_lt_blocks (g := g) n)

/-- A number lies before the end of its block. -/
theorem lt_blocks_blockOf (n : ℕ) : n < blocks g (blockOf g n + 1) :=
  Nat.find_spec (exists_lt_blocks n)

/-- A number lies at or after the start of its block. -/
theorem blocks_blockOf_le (n : ℕ) : blocks g (blockOf g n) ≤ n := by
  rcases h : blockOf g n with _ | k
  · simp [blocks]
  · have := Nat.find_min (exists_lt_blocks (g := g) n) (m := k)
      (by unfold blockOf at h; omega)
    omega

/-- If `g` fixes `U`, it cannot increase `U`-almost every point. -/
theorem false_of_increasing (hU : U.map g = U) {W : Set ℕ} (hW : W ∈ U)
    (hgt : ∀ n ∈ W, n < g n) : False := by
  have hge : ∀ n ∈ W, blockOf g n ≤ blockOf g (g n) := fun n hn ↦ by
    by_contra h
    push Not at h
    have h1 := lt_blocks_blockOf (g := g) (g n)
    have h2 := (blocks_mono (g := g)).monotone (show blockOf g (g n) + 1 ≤ blockOf g n by omega)
    have h3 := blocks_blockOf_le (g := g) n
    have := hgt n hn
    omega
  have hle : ∀ n ∈ W, blockOf g (g n) ≤ blockOf g n + 1 := fun n _ ↦
    Nat.find_min' _ (apply_lt_blocks (lt_blocks_blockOf n))
  have hsplit : {n ∈ W | blockOf g (g n) = blockOf g n} ∪
      {n ∈ W | blockOf g (g n) = blockOf g n + 1} ∈ U := by
    refine mem_of_superset hW fun n hn ↦ ?_
    rcases (hge n hn).eq_or_lt with h | h
    · exact Or.inl ⟨hn, h.symm⟩
    · exact Or.inr ⟨hn, le_antisymm (hle n hn) h⟩
  rcases Ultrafilter.union_mem_iff.1 hsplit with h | h
  · refine false_of_decreasing hU h (fun n ↦ blocks g (blockOf g n + 1) - n) fun n hn ↦ ?_
    have h1 := lt_blocks_blockOf (g := g) (g n)
    rw [hn.2] at h1
    have := hgt n hn.1
    simp only [hn.2]
    omega
  · refine false_of_colouring hU h (fun n ↦ (blockOf g n).bodd) fun n hn ↦ ?_
    simp only [hn.2, Nat.bodd_succ]
    cases (blockOf g n).bodd <;> simp

/-- Katětov's theorem: a self-map of `ℕ` fixing an ultrafilter `U` is the identity on a member
of `U`. -/
theorem fixed_mem (hU : U.map g = U) : {n | g n = n} ∈ U := by
  by_contra h
  have hW : {n | g n < n} ∪ {n | n < g n} ∈ U := by
    refine mem_of_superset (Ultrafilter.compl_mem_iff_notMem.2 h) fun n hn ↦ ?_
    rcases lt_or_gt_of_ne (show g n ≠ n from hn) with h' | h'
    · exact Or.inl h'
    · exact Or.inr h'
  rcases Ultrafilter.union_mem_iff.1 hW with h' | h'
  · exact false_of_decreasing hU h' id fun n hn ↦ hn
  · exact false_of_increasing hU h' fun n hn ↦ hn

end TopologyByExample.KatetovUltrafilter
