/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceLists
public import Mathlib.Data.Nat.Find

/-!
# Simultaneous approximation on countably many coordinates

At each integer choose a point modelling as many of the increasing
finite tests as possible, up to the index of the integer itself.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces

open Set Filter

variable {X I : Type} {B : I → Set X} {A : I → Set ℕ} {S : Set I}

theorem Represents.approximation [Nonempty X] (h : Represents B A S)
    (hc : S.Countable) : ∃ f : ℕ → X, ∀ i ∈ S, ∀ᶠ n in atTop, n ∈ A i ↔ f n ∈ B i := by
  classical
  obtain ⟨F, hm, hf, he⟩ := exhaust hc
  let P (n k : ℕ) := ∃ x, Match B A (F k) n x
  have aux (n : ℕ) : ∃ y : X, ∀ k ≤ n, P n k → Match B A (F k) n y := by
    by_cases hp : P n (Nat.findGreatest (P n) n)
    · obtain ⟨y, hy⟩ := hp
      exact ⟨y, fun k hkn hk ↦ hy.mono (hm (Nat.le_findGreatest hkn hk))⟩
    exact ⟨Classical.arbitrary X, fun k hkn hk ↦ (hp (Nat.findGreatest_spec hkn hk)).elim⟩
  choose f hF using aux
  refine ⟨f, fun i hi ↦ ?_⟩
  obtain ⟨k, hk⟩ := he i hi
  filter_upwards [eventually_ge_atTop k, h.models _ (hf k).1 (hf k).2] with n hn hn'
  exact hF n k hn hn' i hk

end TopologyByExample.MooreTraces
