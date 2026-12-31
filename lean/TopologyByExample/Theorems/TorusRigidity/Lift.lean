/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArgumentSubgroup

/-!
# Joint continuity of normalized arguments

For a continuously parametrized family of circle maps, take any argument of each map
and subtract its value at a fixed point. These differences form a continuous family.
Near a given parameter, compare with its chosen argument by taking a single branch of
the argument of the pointwise quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function Set Filter Topology

namespace TopologyByExample.TorusRigidity

variable {X P : Type*} [TopologicalSpace X] [TopologicalSpace P]

/-- Two real arguments of the same function have the same increments. -/
theorem argument_sub_eq [PreconnectedSpace X] (x₀ x : X) (u v : C(X, ℝ))
    (he : ∀ y, Circle.exp (u y) = Circle.exp (v y)) :
    u x - u x₀ = v x - v x₀ := by
  have h := Circle.isCoveringMap_exp.eq_of_comp_eq
    (u.continuous.sub (continuous_const (y := u x₀)))
    (v.continuous.sub (continuous_const (y := v x₀)))
    (by funext y; simp [he]) x₀ (by simp)
  exact congrFun h x

/-- Subtracting the argument at a fixed point removes the choice of branch and makes a
pointwise family of lifts jointly continuous. -/
theorem continuous_argument_sub [CompactSpace X] [PreconnectedSpace X]
    (x₀ : X) (u : P → C(X, ℝ)) (hc : Continuous fun p : P × X ↦ Circle.exp (u p.1 p.2)) :
    Continuous fun p : P × X ↦ u p.1 p.2 - u p.1 x₀ := by
  rw [continuous_iff_continuousAt]
  rintro ⟨g, x⟩
  obtain ⟨e, he, h⟩ := isLocalHomeomorph_circleExp 0
  have h₁ : (1 : Circle) ∈ e.target := by
    simpa [← h] using e.map_source he
  let r := fun p : P × X ↦ Circle.exp (u p.1 p.2) / Circle.exp (u g p.2)
  have hr : Continuous r :=
    hc.div' (Circle.exp.continuous.comp ((u g).continuous.comp continuous_snd))
  have hrg (y : X) : r (g, y) ∈ e.target := by simpa [r] using h₁
  obtain ⟨U, V, ho, -, hg, hv, hsub⟩ :=
    generalized_tube_lemma (isCompact_singleton (x := g)) (isCompact_univ (X := X))
      (e.open_target.preimage hr) (by rintro ⟨a, y⟩ ⟨ha, -⟩; obtain rfl := ha; exact hrg y)
  let v := fun p : P × X ↦ e.symm (r p) + u g p.2
  have hvcont (y : X) : ContinuousAt v (g, y) :=
    ((e.continuousAt_symm (hrg y)).comp hr.continuousAt).add
      ((u g).continuous.comp continuous_snd).continuousAt
  have heq (a : P) (ha : a ∈ U) (y : X) :
      u a y - u a x₀ = v (a, y) - v (a, x₀) := by
    have hm (z : X) : r (a, z) ∈ e.target := hsub ⟨ha, hv (mem_univ z)⟩
    let w : C(X, ℝ) := ⟨fun z ↦ v (a, z),
      (e.continuousOn_symm.comp_continuous
        (hr.comp (continuous_const.prodMk continuous_id)) hm).add (u g).continuous⟩
    apply argument_sub_eq x₀ y (u a) w
    intro z
    change _ = Circle.exp (e.symm (r (a, z)) + u g z)
    rw [Circle.exp_add, show Circle.exp (e.symm (r (a, z))) = r (a, z) by
      rw [h]; exact e.right_inv (hm z)]
    exact (div_mul_cancel _ _).symm
  have hbase : ContinuousAt (fun p : P × X ↦ v (p.1, x₀)) (g, x) :=
    (hvcont x₀).comp (x := (g, x)) (g := v) (f := fun p : P × X ↦ (p.1, x₀))
      (continuous_fst.prodMk continuous_const).continuousAt
  refine ((hvcont x).sub hbase).congr_of_eventuallyEq ?_
  filter_upwards [(ho.preimage continuous_fst).mem_nhds
    (show (g, x) ∈ Prod.fst ⁻¹' U from hg (mem_singleton _))] with p hp
  exact heq p.1 hp p.2

end TopologyByExample.TorusRigidity
