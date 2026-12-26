/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.SublevelModels

/-!
# Level surfaces in the compact model

At fixed height, the compact operator embeds the level surface by itself.
The same ray construction as for the graph gives arbitrarily small
motions of the whole compact convex model into this surface.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Bornology

namespace TopologyByExample.Banach.ConvexModel

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace E]
  {p : E → ℝ} {r : ℝ} {J : E →L[ℝ] F}

/-- Approximate the inclusion of the compact closure by a map through
the level surface, keeping the shadow in the range of the operator. -/
theorem approximate_level (hi : ¬ FiniteDimensional ℝ E) (hj : IsCompactOperator J)
    (hp : Continuous p) (hc : ConvexOn ℝ univ p) (hn : ∀ x, ‖x‖ ≤ p x) (hr : p 0 < r)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ f : ↥(closure (J '' {x | p x < r})) → {x // p x = r}, Continuous f ∧
      ∀ x, dist (J (f x)) x.val < ε := by
  have hr' : 0 < 2 * r := mul_pos zero_lt_two ((norm_nonneg _).trans_lt ((hn 0).trans_lt hr))
  obtain ⟨v, hv, hv'⟩ := exists_small_image_unit hi hj (div_pos (half_pos hε) hr')
  let K := closure (J '' {x | p x < r})
  have hu : Convex ℝ {x | p x < r} := by simpa using hc.convex_lt r
  obtain ⟨g, hg, hm⟩ := exists_approximate_lift (isOpen_lt hp continuous_const) hu J
    (continuous_subtypeVal (p := (· ∈ K))) (fun x ↦ x.property) continuous_const
    (fun _ ↦ half_pos hε)
  obtain ⟨a, ha, he⟩ := exists_continuous_ray hp hc hn hv hg (continuous_const (y := r))
    (fun x ↦ (hm x).1)
  refine ⟨fun x ↦ ⟨a x • v + g x, (he x).2⟩,
    ((ha.smul continuous_const).add hg).subtype_mk _, fun x ↦ ?_⟩
  have hd : dist (J (a x • v + g x)) (J (g x)) < ε / 2 := by
    rw [dist_eq_norm, map_add, add_sub_cancel_right, map_smul, norm_smul, Real.norm_eq_abs,
      abs_of_pos (he x).1.1, mul_comm]
    exact (mul_le_mul_of_nonneg_left (he x).1.2 (norm_nonneg _)).trans_lt
      ((lt_div_iff₀ hr').mp hv')
  exact (dist_triangle _ (J (g x)) x.val).trans_lt
    ((add_lt_add hd (hm x).2).trans_eq (add_halves ε))

/-- The level surface in a coercive convex graph model is homeomorphic
to the countable product of real lines. -/
theorem level_homeomorph_realPower (hi : ¬ FiniteDimensional ℝ E)
    (hj : IsCompactOperator J) (hji : Function.Injective J) (hp : Continuous p)
    (hc : ConvexOn ℝ univ p) (hn : ∀ x, ‖x‖ ≤ p x) (hr : p 0 < r)
    (he : IsEmbedding (fun x ↦ (J x, p x))) :
    Nonempty (↥{x | p x = r} ≃ₜ (ℕ → ℝ)) := by
  let U := {x | p x < r}
  let K := closure (J '' U)
  have hb : IsBounded U :=
    isBounded_iff_forall_norm_le.mpr ⟨r, fun x hx ↦ (hn x).trans (le_of_lt hx)⟩
  have hk : IsCompact K :=
    IsCompactOperator.isCompact_closure_image_of_bounded (f := J.toLinearMap) hj hb
  have hu : Convex ℝ U := by simpa [U] using hc.convex_lt r
  have hg (x : {x // p x = r}) : J x.val ∈ K := by
    have hx : x.val ∈ closure U := by
      rw [show closure U = _ from closure_sublevel hp hc hr]
      exact x.property.le
    exact J.continuous.continuousOn.image_closure (mem_image_of_mem J hx)
  let g : {x // p x = r} → K := fun x ↦ ⟨J x.val, hg x⟩
  have hge : IsEmbedding g := by
    apply IsEmbedding.subtypeVal.of_comp_iff.mp
    apply (isEmbedding_prodMkLeft r).of_comp_iff.mp
    have he' : (fun x : {x // p x = r} ↦ (J x.val, r)) =
        (fun y ↦ (J y, p y)) ∘ Subtype.val := by
      funext x
      exact Prod.ext rfl x.property.symm
    change IsEmbedding (fun x : {x // p x = r} ↦ (J x.val, r))
    rw [he']
    exact he.comp IsEmbedding.subtypeVal
  have : IsCompletelyMetrizableSpace {x // p x = r} :=
    (isClosed_eq hp continuous_const).isGδ.isCompletelyMetrizableSpace
  refine homeomorph_realPower_of_model hi hji (isOpen_lt hp continuous_const) hu ⟨0, hr⟩
    hk rfl hge ?_ ?_
  · rintro _ ⟨x, hx, heq⟩ ⟨y, rfl⟩
    have hxy : x = y.val := hji heq
    exact (show p x < r from hx).ne ((congrArg p hxy).trans y.property)
  intro ε hε
  obtain ⟨f, hf, hd⟩ := approximate_level hi hj hp hc hn hr hε
  exact ⟨g ∘ f, hge.continuous.comp hf, fun x ↦ mem_range_self _, hd⟩

end TopologyByExample.Banach.ConvexModel
