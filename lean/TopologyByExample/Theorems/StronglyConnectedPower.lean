/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Spaces.HewittBernsteinTPD
public import TopologyByExample.Theorems.GridProperties

/-!
# Products of strongly connected spaces

A continuous real function `f` on a product `∏ Yᵢ` of strongly connected spaces is constant:
changing one coordinate of a point does not change the value of `f`, since `f` restricted to that
coordinate slice is a continuous real function on `Yᵢ`; so `f` is constant on the set of points
that differ from a fixed point `x` in finitely many coordinates, which is dense. So the product is
strongly connected.

The space `TopologyByExample.HewittBernsteinTPD.Space` is Hausdorff, strongly connected and has at
least two points, so its power indexed by `Set ℝ` is Hausdorff, strongly connected, and has
cardinality at least `2 ^ 2 ^ 𝔠 > 2 ^ 𝔠`.

The declarations are in the namespace `TopologyByExample.StronglyConnectedPower`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Cardinal

namespace TopologyByExample.StronglyConnectedPower

variable {ι : Type*} {Y : ι → Type*} [∀ i, TopologicalSpace (Y i)]
  [∀ i, StronglyConnectedSpace (Y i)]

/-- A product of strongly connected spaces is strongly connected. -/
theorem stronglyConnectedSpace_pi : StronglyConnectedSpace (∀ i, Y i) := by
  classical
  refine ⟨fun f x y ↦ ?_⟩
  have hupd : ∀ (w : ∀ i, Y i) (i : ι) (z : Y i), f (Function.update w i z) = f w := by
    intro w i z
    let g : C(Y i, ℝ) := ⟨fun z ↦ f (Function.update w i z),
      f.continuous.comp (continuous_const.update i continuous_id)⟩
    have := StronglyConnectedSpace.apply_eq_apply g z (w i)
    simpa [g] using this
  have hfin : ∀ (s : Finset ι) (v : ∀ i, Y i), (∀ j ∉ s, v j = x j) → f v = f x := by
    intro s
    induction s using Finset.induction_on with
    | empty =>
      intro v hv
      rw [show v = x from funext fun j ↦ hv j (Finset.notMem_empty j)]
    | insert i s _ ih =>
      intro v hv
      have h1 : f (Function.update v i (x i)) = f x := by
        refine ih _ fun j hj ↦ ?_
        by_cases hji : j = i
        · subst hji; simp
        · rw [Function.update_of_ne hji]
          exact hv j (by simp [hji, hj])
      rw [← h1, ← hupd (Function.update v i (x i)) i (v i)]
      simp
  have hD : Dense {v : ∀ i, Y i | ∃ s : Finset ι, ∀ j ∉ s, v j = x j} := by
    rw [dense_iff_inter_open]
    rintro U hU ⟨z, hz⟩
    obtain ⟨I, u, hu, hIU⟩ := isOpen_pi_iff.1 hU z hz
    refine ⟨fun j ↦ if j ∈ I then z j else x j, hIU fun j hj ↦ ?_, I, fun j hj ↦ by simp [hj]⟩
    rw [ite_eq_left (Finset.mem_coe.1 hj)]
    exact (hu j hj).2
  have hc : (f : (∀ i, Y i) → ℝ) = fun _ ↦ f x :=
    Continuous.ext_on hD f.continuous continuous_const fun v ⟨s, hs⟩ ↦ hfin s v hs
  exact (congrFun hc y).symm ▸ congrFun hc x

/-- The power of `HewittBernsteinTPD.Space` indexed by `Set ℝ`. -/
abbrev Power : Type := Set ℝ → HewittBernsteinTPD.Space

theorem two_pow_continuum_lt_mk_power : (2 : Cardinal) ^ 𝔠 < #Power := by
  obtain ⟨a, b, hab⟩ : ∃ a b : HewittBernsteinTPD.Space, a ≠ b := by
    by_contra h
    push Not at h
    exact HewittBernsteinTPD.not_subsingleton ⟨h⟩
  classical
  have hinj : Function.Injective fun S : Set (Set ℝ) ↦
      (fun i ↦ if i ∈ S then a else b : Power) := by
    intro S T h
    ext i
    have := congrFun h i
    by_cases hS : i ∈ S <;> by_cases hT : i ∈ T <;> simp_all [hab.symm]
  refine lt_of_lt_of_le ?_ (mk_le_of_injective hinj)
  rw [mk_set, mk_set, mk_real]
  exact cantor _

end TopologyByExample.StronglyConnectedPower
