/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.KernelHull
public import TopologyByExample.Theorems.Banach.Rosenthal.StrongAction
public import Mathlib.Topology.ContinuousMap.Compact

/-!
# Translation action on the compactification

The normed group acts jointly continuously on the compactification by
translation. The induced action on continuous functions has an embedded
orbit consisting of coordinate evaluations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Banach.HasStableNorm

variable {E : Type*} [NormedAddCommGroup E]

/-- The common Lipschitz estimate makes evaluation jointly continuous. -/
theorem continuous_pair_eval : Continuous (fun p : E × Hull E ↦ p.2.val p.1) := by
  refine continuous_iff_continuousAt.mpr fun p ↦ Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  have hx := Metric.tendsto_nhds.mp (continuous_fst.tendsto p) _ (half_pos hε)
  have hz := Metric.tendsto_nhds.mp
    (((continuous_eval p.1).comp continuous_snd).tendsto p) _ (half_pos hε)
  filter_upwards [hx, hz] with q hq hz'
  have h := (lipschitz_eval q.2).dist_le_mul q.1 p.1
  rw [NNReal.coe_one, one_mul] at h
  exact (dist_triangle _ (q.2.val p.1) _).trans_lt
    ((add_lt_add (h.trans_lt hq) hz').trans_eq (add_halves _))

/-- Translation preserves the compactification. -/
def translate (x : E) (z : Hull E) : Hull E := by
  let τ : (E → ℝ) → (E → ℝ) := fun f y ↦ f (x + y)
  have hτ : Continuous τ := continuous_pi fun y ↦ continuous_apply (x + y)
  have hm : MapsTo τ (range kernel) (range kernel) := by
    rintro _ ⟨u, rfl⟩
    exact ⟨u + x, funext fun y ↦ by simp only [τ, kernel, add_assoc]⟩
  exact ⟨τ z.val, hm.closure hτ z.property⟩

/-- Translation by zero. -/
theorem translate_zero (z : Hull E) : translate 0 z = z :=
  Subtype.ext (funext fun y ↦ congrArg z.val (zero_add y))

/-- Translation is a right action. -/
theorem translate_add (x y : E) (z : Hull E) :
    translate (x + y) z = translate y (translate x z) :=
  Subtype.ext (funext fun t ↦ congrArg z.val (add_assoc x y t))

/-- Translation by any element is surjective. -/
theorem surjective_translate (x : E) : Function.Surjective (translate x) :=
  fun z ↦ ⟨translate (-x) z, by rw [← translate_add, neg_add_cancel, translate_zero]⟩

/-- Joint continuity of the translation action. -/
theorem continuous_translate : Continuous (fun p : E × Hull E ↦ translate p.1 p.2) := by
  apply IsInducing.subtypeVal.continuous_iff.mpr
  refine continuous_pi fun y ↦ ?_
  exact (continuous_pair_eval (E := E)).comp
    ((continuous_fst.add (continuous_const (y := y))).prodMk continuous_snd)

/-- The induced action by precomposition. -/
def action (E : Type*) [NormedAddCommGroup E] :
    StrongLinearAction (Multiplicative E) C(Hull E, ℝ) where
  act g :=
    { toFun f := ⟨fun z ↦ f (translate g.toAdd z),
        f.continuous.comp (continuous_translate.comp (continuous_const.prodMk continuous_id))⟩
      map_add' _ _ := rfl
      map_smul' _ _ := rfl
      norm_map' f := by
        apply le_antisymm
        · exact (ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun z ↦ f.norm_coe_le_norm _
        · refine (ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun z ↦ ?_
          obtain ⟨w, rfl⟩ := surjective_translate g.toAdd z
          let F : C(Hull E, ℝ) := ⟨fun z ↦ f (translate g.toAdd z),
            f.continuous.comp (continuous_translate.comp (continuous_const.prodMk continuous_id))⟩
          exact F.norm_coe_le_norm w }
  one_act f := ContinuousMap.ext fun z ↦ congrArg f (translate_zero z)
  mul_act g h f := ContinuousMap.ext fun z ↦ congrArg f (translate_add g.toAdd h.toAdd z)
  continuous_act f := ContinuousMap.continuous_of_continuous_uncurry _ <|
    f.continuous.comp (continuous_translate (E := E))

/-- The base point of the evaluation orbit. -/
def origin (E : Type*) [NormedAddCommGroup E] : C(Hull E, ℝ) :=
  ⟨fun z ↦ z.val 0, continuous_eval _⟩

/-- The evaluation orbit parametrizes all coordinates. -/
theorem act_origin (x : Multiplicative E) (z : Hull E) :
    (action E).act x (origin E) z = z.val x.toAdd :=
  congrArg z.val (add_zero _)

/-- The orbit of evaluation at zero embeds the group. -/
theorem isEmbedding_act_origin :
    IsEmbedding (fun x : Multiplicative E ↦ (action E).act x (origin E)) := by
  let f : C(Hull E, ℝ) → E → ℝ := fun F x ↦ F (point x)
  have hc : Continuous f := continuous_pi fun x ↦ continuous_eval_const _
  refine IsEmbedding.of_comp ((action E).continuous_act (origin E)) hc ?_
  have he : (f ∘ fun x : Multiplicative E ↦ (action E).act x (origin E)) =
      kernel ∘ Multiplicative.toAdd := by
    funext x y
    exact (act_origin x (point y)).trans (kernel_comm _ _)
  rw [he]
  exact isEmbedding_kernel.comp (IsEmbedding.id (X := E))

end TopologyByExample.Banach.HasStableNorm
