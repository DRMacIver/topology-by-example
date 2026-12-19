/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpTightness

/-!
# Choosing a diagonal by successive subsequences

The children of a sequence of column indices come with neighbourhoods. At a
point of such a neighbourhood the chosen subsequence eventually works in every row up to
its current position. A countable family of simultaneous choices lets us find one branch
whose neighbourhoods cover the space. Descending the branch preserves earlier estimates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.PointwiseFunctionSpace.DiagonalTree

/-- A subsequence, represented by its increasing list of indices. -/
abbrev Indices := {f : ℕ → ℕ // StrictMono f}

private def node (step : Indices → ℕ → Indices) : List ℕ → Indices
  | [] => ⟨id, strictMono_id⟩
  | n :: s =>
    let u := node step s
    let v := step u n
    ⟨u.val ∘ v.val, u.property.comp v.property⟩

private def branch (pick : ℕ → List ℕ → ℕ) : ℕ → List ℕ
  | 0 => []
  | n + 1 => pick n (branch pick n) :: branch pick n

private theorem descends (step : Indices → ℕ → Indices) (pick : ℕ → List ℕ → ℕ)
    {i j : ℕ} (hij : i ≤ j) (m : ℕ) :
    ∃ l ≥ m, (node step (branch pick j)).val m = (node step (branch pick i)).val l := by
  induction j, hij using Nat.le_induction generalizing m with
  | base => exact ⟨m, le_rfl, rfl⟩
  | succ j _ ih =>
    let v := step (node step (branch pick j)) (pick j (branch pick j))
    obtain ⟨l, hl, he⟩ := ih (v.val m)
    exact ⟨l, (v.property.id_le m).trans hl, he⟩

variable {X : Type*}

/-- Turn countably many schedules of clopen choices into a single diagonal.
Each demand is revisited arbitrarily late along the branch. -/
theorem diagonal (W : ℕ → ℕ → Set X) (V : Indices → ℕ → Set X)
    (step : Indices → ℕ → Indices)
    (hstep : ∀ u n, ∀ x ∈ V u n, ∀ᶠ k in atTop, ∀ i ≤ k, x ∉ W i (u.val ((step u n).val k)))
    (hs : ∀ e : ℕ → Indices, ∃ a : ℕ → ℕ → ℕ → ℕ,
      ∀ x : X, ∃ d : ℕ, ∀ᶠ k in atTop, ∀ i ≤ k, x ∈ V (e i) (a d k i)) :
    ∃ b : ℕ → ℕ, ∀ x : X, ∀ᶠ k in atTop, x ∉ W k (b k) := by
  obtain ⟨e, he⟩ := exists_surjective_nat (List ℕ)
  choose code hcode using he
  obtain ⟨a, ha⟩ := hs (node step ∘ e)
  let pick (n : ℕ) (s : List ℕ) := a (Nat.unpair n).1 (max n (code s)) (code s)
  let B := branch pick
  refine ⟨fun k ↦ (node step (B (k + 1))).val k, fun x ↦ ?_⟩
  obtain ⟨d, hd⟩ := ha x
  obtain ⟨N, hN⟩ := eventually_atTop.1 hd
  let t := Nat.pair d N
  have ht : N ≤ t := Nat.right_le_pair _ _
  have hx : x ∈ V (node step (B t)) (pick t (B t)) := by
    have h := hN (max t (code (B t))) (ht.trans (le_max_left _ _))
      (code (B t)) (le_max_right _ _)
    simp only [Function.comp_apply, hcode] at h
    simpa only [pick, show (Nat.unpair t).1 = d by simp only [t, Nat.unpair_pair]] using h
  obtain ⟨m, hm⟩ := eventually_atTop.1 (hstep _ _ x hx)
  filter_upwards [eventually_ge_atTop m, eventually_ge_atTop t] with k hmk htk
  obtain ⟨l, hkl, hl⟩ := descends step pick (Nat.succ_le_succ htk) k
  change x ∉ W k ((node step (branch pick (k + 1))).val k)
  rw [hl]
  exact hm l (hmk.trans hkl) k hkl

end TopologyByExample.PointwiseFunctionSpace.DiagonalTree
