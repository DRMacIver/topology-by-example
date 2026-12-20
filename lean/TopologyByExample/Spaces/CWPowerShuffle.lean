/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWPowerShuffleBoundary
public import TopologyByExample.Spaces.CWPowerShuffleCup

/-!
# Detecting a mod-two cup square by a symmetric product

For a two-cycle with all vertices at a common point, take the three
shuffles starting with a step in the first factor for each ordered pair
of simplices. After applying a symmetric map the result annihilates
coboundaries. On a square the evaluation reduces to the square of the
original pairing if first homology vanishes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWPower

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

open Shuffle

private theorem sum_at (a : Co X 2) (z : Chains X 2) :
    ∑ s ∈ z.support, atSimplex a s = a z := by
  unfold atSimplex
  rw [← map_sum]
  apply congrArg a
  refine Eq.trans ?_ (Finsupp.sum_single z)
  apply Finset.sum_congr rfl
  intro s hs
  have h := ((show ∀ c : F, c = 0 ∨ c = 1 by decide) (z s)).resolve_left
    (Finsupp.mem_support_iff.mp hs)
  exact congrArg (Finsupp.single s) h.symm

private theorem sum_delta (μ : C(X × X, Y)) (hμ : ∀ x y, μ (x, y) = μ (y, x))
    (z : Chains X 2) (hz : concreteBoundary F X 1 z = 0) (b : Co Y 3) :
    ∑ s ∈ z.support, ∑ t ∈ z.support, total μ (δ b) s t = 0 := by
  have left : ∑ s ∈ z.support, ∑ t ∈ z.support,
      atSimplex (δ (ofFn (fun u ↦ leftTerm μ b u t))) s = 0 := by
    rw [Finset.sum_comm]
    simp only [sum_at, δ, LinearMap.comp_apply, hz, map_zero, Finset.sum_const_zero]
  have right : ∑ s ∈ z.support, ∑ t ∈ z.support,
      atSimplex (δ (ofFn (rightTerm μ b s))) t = 0 := by
    simp only [sum_at, δ, LinearMap.comp_apply, hz, map_zero, Finset.sum_const_zero]
  have transposed : ∑ s ∈ z.support, ∑ t ∈ z.support, correction μ b s t =
      ∑ s ∈ z.support, ∑ t ∈ z.support, correction μ b t s := Finset.sum_comm
  simp only [total_delta μ b _ _ hμ, Finset.sum_add_distrib]
  rw [left, right, zero_add, zero_add, transposed, twice]

/-- A symmetric map detects the cup square of a two-cocycle if its
restriction to the first axis pairs nontrivially with a based two-cycle
and the mod-two first homology of the input vanishes. -/
theorem square_nonzero (μ : C(X × X, Y)) (hμ : ∀ x y, μ (x, y) = μ (y, x))
    (o : X) (a : Co Y 2) (ha : δ a = 0) (h₁ : Subsingleton (SingularHomology F X 1))
    (z : Chains X 2) (hz : concreteBoundary F X 1 z = 0)
    (he : pull (μ.comp (ContinuousMap.prodMk (ContinuousMap.id X) (ContinuousMap.const X o)))
      a z = 1) (hb : ∀ s ∈ z.support, Based o s) : ¬Exact (square a) := by
  change pull (axis μ o) a z = 1 at he
  rintro ⟨b, hc⟩
  have hzero := sum_delta μ hμ z hz b
  rw [hc] at hzero
  have hone : ∑ s ∈ z.support, ∑ t ∈ z.support, total μ (square a) s t = 1 := by
    calc
      _ = ∑ s ∈ z.support, ∑ t ∈ z.support,
          atSimplex (pull (axis μ o) a) s * atSimplex (pull (axis μ o) a) t := by
        refine Finset.sum_congr rfl fun s hs ↦ Finset.sum_congr rfl fun t ht ↦ ?_
        exact total_square μ a s t hμ ha h₁ (hb s hs) (hb t ht)
      _ = 1 := by simp only [← Finset.mul_sum, sum_at, he, mul_one]
  exact one_ne_zero (hone.symm.trans hzero)

end TopologyByExample.CWPower
