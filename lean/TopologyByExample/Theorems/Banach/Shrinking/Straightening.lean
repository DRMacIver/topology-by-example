/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.Motion
public import TopologyByExample.Theorems.Banach.Shrinking.Extension
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# Straightening a closed copy of a product

An auxiliary coordinate stores the original base point. This lets us
move the first coordinate by a controlled amount while retaining enough
information to invert the move. The final shear uses a continuous
extension along the given closed embedding.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function

namespace TopologyByExample.Banach.Shrinking

/-- Translation of the second coordinate, depending on the first. -/
def addShear {X V : Type*} [TopologicalSpace X] [AddCommGroup V]
    [TopologicalSpace V] [IsTopologicalAddGroup V] (f : X → V) (hf : Continuous f) :
    X × V ≃ₜ X × V where
  toFun u := (u.1, u.2 + f u.1)
  invFun u := (u.1, u.2 - f u.1)
  left_inv _ := Prod.ext rfl (add_sub_cancel_right _ _)
  right_inv _ := Prod.ext rfl (sub_add_cancel _ _)
  continuous_toFun := continuous_fst.prodMk (continuous_snd.add (hf.comp continuous_fst))
  continuous_invFun := continuous_fst.prodMk (continuous_snd.sub (hf.comp continuous_fst))

variable {X F : Type*} [MetricSpace X] [AddCommGroup X] [Module ℝ X]
  [IsTopologicalAddGroup X] [ContinuousSMul ℝ X]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]

/-- Straighten a copy of the product close to first projection, using
one extra copy of the fibre space. -/
theorem exists_straightening {i : X → F} {j : F → X}
    (hi : Continuous i) (hj : Continuous j) (he : LeftInverse j i)
    {U : Set (X × X)} (ho : IsOpen U) (hd : ∀ x, (x, x) ∈ U) :
    ∃ V : Set (X × X), IsOpen V ∧ (∀ x, (x, x) ∈ V) ∧
      ∀ k : X × F → X, IsClosedEmbedding k → (∀ p, (p.1, k p) ∈ V) →
        ∀ z : F × F, ∃ e : X × F × F ≃ₜ X × F × F,
          (∀ x y, e (x, y, 0) = (k (x, y), z)) ∧ ∀ u, (u.1, (e u).1) ∈ U := by
  obtain ⟨V, hv, hvd, hm⟩ := exists_graph_motion (F × F) ho hd
  refine ⟨V, hv, hvd, fun k hk hclose z ↦ ?_⟩
  let a := addShear (fun x ↦ ((0 : F), i x)) (continuous_const.prodMk hi)
  obtain ⟨b, hb, hu⟩ := hm (fun p ↦ j p.2) (fun p ↦ k (j p.2, p.1))
    (hj.comp continuous_snd)
    (hk.continuous.comp ((hj.comp continuous_snd).prodMk continuous_fst))
    (fun p ↦ hclose (j p.2, p.1))
  obtain ⟨w, hw, hwk⟩ := exists_extension_of_isClosedEmbedding hk
    (f := fun p ↦ z - (p.2, i p.1))
    (continuous_const.sub (continuous_snd.prodMk (hi.comp continuous_fst)))
  refine ⟨(a.trans b).trans (addShear w hw), fun x y ↦ ?_, fun u ↦ hu (a u)⟩
  have ha : a (x, y, 0) = (x, y, i x) :=
    Prod.ext rfl (Prod.ext (add_zero _) (zero_add _))
  have hb' := hb (y, i x)
  change b (j (i x), y, i x) = (k (j (i x), y), y, i x) at hb'
  rw [he x] at hb'
  rw [Homeomorph.trans_apply, Homeomorph.trans_apply, ha, hb']
  exact Prod.ext rfl (show (y, i x) + w (k (x, y)) = z by rw [hwk, add_sub_cancel])

end TopologyByExample.Banach.Shrinking
