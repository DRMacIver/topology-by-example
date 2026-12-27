/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Continuous self-maps of products with constant cross maps

If maps between distinct factors are constant, changing finitely many other coordinates
cannot affect a given output coordinate. Pass to the product by a net of finite changes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinAction

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)]

/-- Every continuous map from one factor to a different one is constant. -/
def Cross (X : I → Type) [∀ i, TopologicalSpace (X i)] : Prop :=
  ∀ ⦃i j⦄, i ≠ j → ∀ ⦃f : X i → X j⦄, Continuous f → ∀ x y, f x = f y

theorem Cross.change [DecidableEq I] (hc : Cross X) {f : (∀ i, X i) → ∀ i, X i}
    (hf : Continuous f) (x : ∀ i, X i) (j : I) (y : X j) {i : I}
    (he : j = i → y = x j) : f (update x j y) i = f x i := by
  by_cases h : j = i
  · rw [he h, update_eq_self]
  have hm : Continuous fun z : X j ↦ f (update x j z) i :=
    (continuous_apply i).comp (hf.comp (continuous_const.update j continuous_id))
  simpa only [update_eq_self] using hc h hm y (x j)

theorem Cross.depends [∀ i, T2Space (X i)] (hc : Cross X) {f : (∀ i, X i) → ∀ i, X i}
    (hf : Continuous f) {x y : ∀ i, X i} {i : I} (he : x i = y i) : f x i = f y i := by
  classical
  let z := fun (s : Finset I) (j : I) ↦ if j ∈ s then y j else x j
  have hz (s : Finset I) : f (z s) i = f x i := by
    induction s using Finset.induction_on with
    | empty => simp [z]
    | @insert j s hj ih =>
      have hm : z (insert j s) = update (z s) j (y j) := by
        funext k
        by_cases h : k = j
        · subst k
          simp [z]
        rw [update_of_ne h]
        simp [z, h]
      rw [hm, hc.change hf, ih]
      intro h
      subst j
      simp [z, hj, he]
  have ht : Tendsto z atTop (𝓝 y) := by
    refine tendsto_pi_nhds.mpr fun j ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop ({j} : Finset I)] with s hs
    exact (ite_eq_left (hs (Finset.mem_singleton_self _))).symm
  have hu : Tendsto (fun s ↦ f (z s) i) atTop (𝓝 (f y i)) :=
    (((continuous_apply i).comp hf).tendsto y).comp ht
  exact tendsto_nhds_unique (tendsto_const_nhds.congr' (Eventually.of_forall
    fun s ↦ (hz s).symm)) hu

end TopologyByExample.BernsteinAction
