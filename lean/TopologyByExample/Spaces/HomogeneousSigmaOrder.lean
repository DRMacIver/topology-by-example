/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Selfmaps respecting an order with a least point

If every continuous selfmap moving p is constant then all continuous
maps from a power into the factor respect the order with least element
p and pairwise incomparable other elements.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

variable {A X : Type*} [TopologicalSpace X]

/-- Every selfmap moving the distinguished point is constant. -/
def ConstantIfMoved (p : X) : Prop :=
  ∀ f : X → X, Continuous f → f p ≠ p → ∀ x, f x = f p

/-- Only coordinates with value p may be changed. -/
def Extends (p : X) (x y : A → X) : Prop := ∀ i, x i ≠ p → y i = x i

variable {p : X} {x y : A → X} {g : (A → X) → X}

open Classical in
/-- A change on one permitted coordinate preserves any value different from p. -/
theorem single_change (hp : ConstantIfMoved p) (hg : Continuous g)
    (h : g x ≠ p) (i : A) (hi : x i = p) (z : X) :
    g (Function.update x i z) = g x := by
  let γ (a : X) := Function.update x i a
  have hc : Continuous γ :=
    (continuous_update (A := fun _ ↦ X) i).comp
      ((continuous_const (y := x)).prodMk continuous_id)
  have he : γ p = x := hi ▸ Function.update_eq_self i x
  have hv : (g ∘ γ) p = g x := congrArg g he
  exact (hp _ (hg.comp hc) (hv.trans_ne h) z).trans hv

/-- Continuous maps out of powers respect the coordinate order. -/
theorem preserved [T1Space X] (hp : ConstantIfMoved p) (hg : Continuous g)
    (he : Extends p x y) (h : g x ≠ p) : g y = g x := by
  classical
  let patch (F : Finset A) (i : A) := if i ∈ F then y i else x i
  have hf (F : Finset A) : g (patch F) = g x := by
    induction F using Finset.induction with
    | empty => simp [patch]
    | @insert i F hi ih =>
      have hxi : patch F i = x i := ite_eq_right hi
      have hs : patch (insert i F) = Function.update (patch F) i (y i) := by
        funext j
        by_cases hj : j = i
        · subst j
          simp [patch]
        rw [Function.update_of_ne hj]
        simp [patch, hj]
      rw [hs]
      by_cases hx : x i = p
      · exact (single_change hp hg (ih.trans_ne h) i (hxi.trans hx) _).trans ih
      rw [he i hx, ← hxi, Function.update_eq_self]
      exact ih
  have ht : Tendsto patch atTop (𝓝 y) := by
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop ({i} : Finset A)] with F hF
    exact (ite_eq_left (hF (Finset.mem_singleton_self i))).symm
  exact isClosed_singleton.mem_of_tendsto ((hg.tendsto y).comp ht) (.of_forall hf)

end TopologyByExample.HomogeneousSigma
