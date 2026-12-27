/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Group
public import Mathlib.Topology.Algebra.IsUniformGroup.Constructions

/-!
# The product uniformity is the left uniformity

The event coordinate of a left difference has exactly the distance to zero
given by the event coordinates of the original pair. The control coordinate
is an ordinary difference.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

open scoped Uniformity
noncomputable section

namespace G

variable {B : Base}

theorem cont_left : Continuous (left (B := B)) :=
  continuous_fst (X := EventGroup B.extend) (Y := Controls B)

theorem cont_right : Continuous (right (B := B)) :=
  continuous_snd (X := EventGroup B.extend) (Y := Controls B)

theorem cont_pair {X : Type*} [TopologicalSpace X] {f : X → EventGroup B.extend}
    {g : X → Controls B} (hf : Continuous f) (hg : Continuous g) :
    Continuous (fun x ↦ pair (f x) (g x)) := hf.prodMk hg

instance : IsTopologicalGroup (G B) where
  continuous_mul := by
    have hf := cont_left (B := B)
    have hg := cont_right (B := B)
    exact cont_pair ((hf.comp continuous_fst).add
      (cont_act (hg.comp continuous_fst) (hf.comp continuous_snd)))
      ((hg.comp continuous_fst).add (hg.comp continuous_snd))
  continuous_inv := cont_pair (cont_act cont_right cont_left) cont_right

theorem left_difference (x y : G B) : dist 0 (x⁻¹ * y).left = dist x.left y.left := by
  rw [left_mul, left_inv, right_inv, ← act_sum, ← act_zero x.right, act_dist]
  have he : x.left + x.left = 0 := by
    simpa only [EventGroup.neg_eq] using neg_add_cancel x.left
  rw [← he, EventGroup.dist_add]

theorem right_difference (x y : G B) : (x⁻¹ * y).right = -x.right + y.right := by
  rw [right_mul, right_inv, controls_neg]

theorem uniformity_coordinates :
    𝓤 (G B) =
      comap (fun p : G B × G B ↦ dist p.1.left p.2.left) (𝓝 0) ⊓
      comap (fun p : G B × G B ↦ -p.1.right + p.2.right) (𝓝 0) := by
  change 𝓤 (EventGroup B.extend × Controls B) = _
  rw [uniformity_prod, Metric.uniformity_eq_comap_nhds_zero,
    uniformity_eq_comap_neg_add_nhds_zero (Controls B), comap_comap, comap_comap]
  rfl

theorem nhds_one_coordinates :
    𝓝 (1 : G B) = comap (fun x : G B ↦ dist 0 x.left) (𝓝 0) ⊓ comap right (𝓝 0) := by
  change 𝓝 ((0, 0) : EventGroup B.extend × Controls B) = _
  rw [nhds_prod_eq, Filter.prod_eq_inf, nhds_eq_comap_uniformity (x := (0 : EventGroup B.extend)),
    Metric.uniformity_eq_comap_nhds_zero, comap_comap, comap_comap]
  rfl

instance : IsLeftUniformGroup (G B) where
  uniformity_eq := by
    rw [uniformity_coordinates, nhds_one_coordinates, comap_inf, comap_comap, comap_comap]
    simp only [Function.comp_def, left_difference, right_difference]

end G
end
end TopologyByExample.InjectiveGroup
