/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Lp.lpSpace

/-!
# The norm graph of an ℓᵖ sum

For finite exponents, coordinate convergence and convergence of the norm imply
norm convergence. The power of the norm of the tail outside a finite set is a
difference of continuous quantities in the proposed topology. This also covers
uncountable index sets and varying, possibly incomplete, normed groups.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Filter Topology
open scoped ENNReal

namespace TopologyByExample.Banach

variable {ι : Type*} {E : ι → Type*} [∀ i, NormedAddCommGroup (E i)]
  {p : ℝ≥0∞} [Fact (1 ≤ p)]

/-- A finite exponent in the normed range is positive as a real number. -/
theorem toReal_pos_of_ne_top (hp : p ≠ ∞) : 0 < p.toReal :=
  ENNReal.toReal_pos (zero_lt_one.trans_le (Fact.out : 1 ≤ p)).ne' hp

/-- A net in a finite-exponent ℓᵖ sum converges precisely when the coordinates
and the norm converge. -/
theorem tendsto_lp_iff (hp : p ≠ ∞) {α : Type*} {l : Filter α}
    {f : α → lp E p} {x : lp E p} :
    Tendsto f l (𝓝 x) ↔
      (∀ i, Tendsto (fun a ↦ f a i) l (𝓝 (x i))) ∧ Tendsto (fun a ↦ ‖f a‖) l (𝓝 ‖x‖) := by
  refine ⟨fun h ↦ ⟨fun i ↦ ((lp.lipschitzWith_one_eval (E := E) p i).continuous.tendsto x).comp h,
    h.norm⟩, ?_⟩
  rintro ⟨hc, hn⟩
  classical
  have hp' := toReal_pos_of_ne_top hp
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  have hε' : 0 < ε / 3 := by positivity
  obtain ⟨s, hs⟩ := (Metric.tendsto_nhds.mp (lp.hasSum_single hp x) _ hε').exists
  let pr (z : lp E p) := ∑ i ∈ s, lp.single p i (z i)
  change dist (pr x) x < ε / 3 at hs
  have hpr : Tendsto (fun a ↦ pr (f a)) l (𝓝 (pr x)) :=
    tendsto_finsetSum s fun i _ ↦
      ((lp.isometry_single (E := E) (p := p) i).continuous.tendsto _).comp (hc i)
  have htail : Tendsto (fun a ↦ dist (f a) (pr (f a)) ^ p.toReal) l
      (𝓝 (dist x (pr x) ^ p.toReal)) := by
    simp only [dist_eq_norm, pr, lp.norm_compl_sum_single hp']
    exact (hn.rpow_const (Or.inr hp'.le)).sub
      (tendsto_finsetSum s fun i _ ↦ (hc i).norm.rpow_const (Or.inr hp'.le))
  have hδ := (Real.rpow_lt_rpow_iff dist_nonneg hε'.le hp').mpr
    (show dist x (pr x) < ε / 3 from (dist_comm x _).trans_lt hs)
  filter_upwards [htail.eventually_lt_const hδ, Metric.tendsto_nhds.mp hpr _ hε'] with a ht h
  have ht' := (Real.rpow_lt_rpow_iff dist_nonneg hε'.le hp').mp ht
  exact (dist_triangle4 _ (pr (f a)) (pr x) _).trans_lt (by linarith)

/-- The graph of the norm, with the product topology on the coordinate factor. -/
def normGraph (x : lp E p) : (∀ i, E i) × ℝ := (x, ‖x‖)

/-- The graph of the norm embeds the ℓᵖ sum into a product. -/
theorem isEmbedding_normGraph (hp : p ≠ ∞) :
    IsEmbedding (normGraph (E := E) (p := p)) := by
  refine ⟨isInducing_iff_nhds.mpr fun x ↦ ?_, fun _ _ he ↦ lp.ext (congrArg Prod.fst he)⟩
  have hc : Continuous (normGraph (E := E) (p := p)) :=
    lp.uniformContinuous_coe.continuous.prodMk continuous_norm
  apply le_antisymm (hc.tendsto x).le_comap
  have ht : Tendsto (normGraph (p := p)) (comap normGraph (𝓝 (normGraph x)))
      (𝓝 (normGraph x)) := tendsto_comap
  exact tendsto_id'.mp ((tendsto_lp_iff hp).mpr
    ⟨fun i ↦ ((continuous_apply i).tendsto _).comp ((continuous_fst.tendsto _).comp ht),
     (continuous_snd.tendsto _).comp ht⟩)

/-- A function into an ℓᵖ sum is continuous iff its coordinates and norm are continuous. -/
theorem continuous_lp_iff (hp : p ≠ ∞) {X : Type*} [TopologicalSpace X] {f : X → lp E p} :
    Continuous f ↔ (∀ i, Continuous fun x ↦ f x i) ∧ Continuous fun x ↦ ‖f x‖ := by
  refine ⟨fun hf ↦ ⟨fun i ↦ (lp.lipschitzWith_one_eval p i).continuous.comp hf, hf.norm⟩,
    fun ⟨hc, hn⟩ ↦ ?_⟩
  exact (isEmbedding_normGraph hp).continuous_iff.mpr ((continuous_pi hc).prodMk hn)

/-- On each sphere around the origin, coordinate convergence alone gives the norm topology. -/
theorem isEmbedding_coordinates_sphere (hp : p ≠ ∞) (r : ℝ) :
    IsEmbedding (fun x : Metric.sphere (0 : lp E p) r ↦ (x.val : ∀ i, E i)) := by
  apply (isEmbedding_prodMkLeft r).of_comp_iff.mp
  have he : (fun x : Metric.sphere (0 : lp E p) r ↦ ((x.val : ∀ i, E i), r)) =
      normGraph ∘ Subtype.val := by
    funext x
    refine Prod.ext rfl ?_
    change r = ‖x.val‖
    exact (dist_zero_right x.val).symm.trans x.property |>.symm
  change IsEmbedding (fun x : Metric.sphere (0 : lp E p) r ↦ ((x.val : ∀ i, E i), r))
  rw [he]
  exact (isEmbedding_normGraph hp).comp IsEmbedding.subtypeVal

end TopologyByExample.Banach
