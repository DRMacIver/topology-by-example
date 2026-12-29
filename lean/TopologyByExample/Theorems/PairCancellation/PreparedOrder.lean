/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Prepared
public import TopologyByExample.Theorems.PlaneReturns.Short
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Continuous order on a prepared spanning disk

The raised side receives no return and the lower side starts no
return. Choose extreme values on disjoint compact parts of the two
sides, with a uniform increase on every return of bounded duration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

open Crossing Tent

variable {X : Type} [MetricSpace X] {e : Space → X} {f : X ≃ₜ X}
  {O : Set X} {a b : ℝ} {l : ℝ → ℝ} {N m : ℕ} {L H : Set X}

/-- A continuous function increasing by one or more along every return
of length at most m, with prescribed values on disjoint compact subsets
of the raised graph and the original axis. -/
theorem Prepared.order (h : Prepared f e O a b l N) (hm : 3 * m ≤ N)
    (hl : IsCompact L) (hh : IsCompact H) (hd : Disjoint L H)
    (hL : L ⊆ edge e a b l) (hH : H ⊆ edge e a b 0) :
    ∃ r : C(X, ℝ), (∀ x, r x ∈ Icc (0 : ℝ) 2) ∧ (∀ x ∈ L, r x = 0) ∧
      (∀ x ∈ H, r x = 2) ∧ ∀ n ∈ Ioc 0 m, ∀ x ∈ disk e a b l,
        (f ^ n) x ∈ disk e a b l → r x + 1 ≤ r ((f ^ n) x) := by
  refine h.sparse.order (h.toTent.compact_disk h.chart) hm hl hh hd ?_ ?_
  · intro n hn x hx hy hy'
    have h₀ := h.toTent.returns h.chart h.radial h.fast m n hn.1 hn.2 x hx hy
    obtain ⟨t, ht, heq⟩ := hL hy'
    obtain ⟨s, hs, hs'⟩ := h.toTent.parameter_surjective h.chart h.radial t
      ⟨h.left.le.trans ht.1, ht.2.trans h.right.le⟩
    exact h₀.2 ⟨_, ⟨s, hs, rfl⟩, hs'.trans heq⟩
  intro n hn x _ hy hx
  obtain ⟨s, hs, rfl⟩ := hH hx
  obtain ⟨t, ht, heq⟩ := h.toTent.forward h.chart h.fast
    (s := s) ⟨hs.1, hs.2.trans h.right.le⟩ n hn.1
  change (f ^ n) (e (s, 0)) ∈ disk e a b l at hy
  rw [heq] at hy
  exact ht.1.not_ge (disk_parameter h.chart hy).2

assert_standard_axioms Prepared.order

end TopologyByExample.FixedPointIndex.Cancellation.Three
