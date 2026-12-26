/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.PPAction
public import TopologyByExample.OpenProblems.Resolved.PPOrbit

/-!
# Ultralimits of translations on the Dieudonné completion

For an ultrafilter on pairs of elements of H, take the limit of hxk
in the completion for each fixed x. A common pseudometric bound gives
continuity of this limit. Its continuous extension to the completion
has inverse obtained by taking the limits of the inverse translations.
For the last step, extend the common pseudometric to the completion
and use it to compare a fixed point with moving inverse images.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Filter Set Topology
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
open TopologyByExample.OpenProblems.Solutions.TbeOp3567

namespace TopologyByExample.OpenProblems.Resolved.PPCompletion

private theorem unclamp {a b : ℝ} (h : min a 1 < min b 1) : a < b :=
  lt_of_not_ge fun h' ↦ h.not_ge (min_le_min h' le_rfl)

variable {G I M : Type} [TopologicalSpace G] [Group G] [ContinuousMul G] [RegularSpace G]
variable [UniformSpace M] [T2Space M] [CompleteSpace M] {e : G → M}
variable (A : Tower G) (he : IsDieudonneCompletion G M e)
  (p : Ultrafilter I) (a b : I → A.H)

include he

omit [T2Space M] in
private theorem image_limit (x : G) :
    ∃ m, Tendsto (fun i ↦ e ((a i).val * x * (b i).val)) p.toFilter (𝓝 m) := by
  apply cauchy_map_iff_exists_tendsto.mp
  apply cauchy_by_metric
  intro Z _ j hj
  rw [map_map]
  refine Metric.cauchy_iff.mpr ⟨inferInstance, ?_⟩
  intro ε hε
  let D := Gauge.metric (j ∘ e) (hj.comp he.2.2.1.continuous)
  obtain ⟨s, hs, ht⟩ := double_small A D p a b x (min ε 1) (by positivity)
  refine ⟨_, image_mem_map hs, ?_⟩
  rintro _ ⟨i, hi, rfl⟩ _ ⟨k, hk, rfl⟩
  have h := ht i hi k hk
  exact (unclamp h)

omit [T2Space M] [CompleteSpace M] in
private theorem common {Z : Type} [MetricSpace Z] (j : M → Z) (hj : Continuous j) :
    ∃ d : M → M → ℝ, Continuous (fun q : M × M ↦ d q.1 q.2) ∧ (∀ m, d m m = 0) ∧
      ∀ (i : I) (x y : G), min (dist (j (e ((a i).val * x * (b i).val)))
        (j (e ((a i).val * y * (b i).val)))) 1 ≤ d (e x) (e y) := by
  let D := Gauge.metric (j ∘ e) (hj.comp he.2.2.1.continuous)
  obtain ⟨E, hE⟩ := double_control A D
  obtain ⟨d, hd, hz, -, -, heq⟩ := he.2.2.2.2 E.d E.cont E.zero E.symm E.tri
  exact ⟨d, hd, hz, fun i x y ↦ (hE (a i) (b i) x y).trans_eq (heq x y).symm⟩

private theorem extend_limit :
    ∃ L : M → M, Continuous L ∧
      ∀ x : G, Tendsto (fun i ↦ e ((a i).val * x * (b i).val)) p.toFilter (𝓝 (L (e x))) := by
  choose f hf using image_limit A he p a b
  have hc : Continuous f := by
    apply continuous_iff_continuousAt.mpr
    intro x U hU
    obtain ⟨Z, _, j, hj, ε, hε, hit⟩ :=
      exists_metric_test (mem_nhds_uniformity_iff_left.mp hU)
    obtain ⟨d, hd, hz, hd'⟩ := common A he a b j hj
    have hb (y : G) : min (dist (j (f y)) (j (f x))) 1 ≤ d (e y) (e x) := by
      exact le_of_tendsto (((hj.continuousAt.tendsto.comp (hf y)).dist
        (hj.continuousAt.tendsto.comp (hf x))).min tendsto_const_nhds)
        (Eventually.of_forall fun i ↦ hd' i y x)
    have h : Continuous (fun y ↦ d (e y) (e x)) :=
      hd.comp (he.2.2.1.continuous.prodMk continuous_const)
    change ∀ᶠ y in 𝓝 x, f y ∈ U
    filter_upwards [(h.tendsto x).eventually
      (gt_mem_nhds (show d (e x) (e x) < min ε 1 by rw [hz]; positivity))] with y hy
    exact hit _ _ (unclamp ((hb _).trans_lt hy)) rfl
  obtain ⟨L, hL, eq⟩ := extend_complete he hc
  exact ⟨L, hL, fun x ↦ by rw [eq]; exact hf x⟩

omit [CompleteSpace M] in
private theorem undo {L R : M → M} (hL : Continuous L) (hR : Continuous R)
    (hl : ∀ x : G, Tendsto (fun i ↦ e ((a i).val * x * (b i).val)) p.toFilter (𝓝 (L (e x))))
    (hr : ∀ x : G, Tendsto (fun i ↦ e ((a i).val⁻¹ * x * (b i).val⁻¹)) p.toFilter (𝓝 (R (e x)))) :
    Function.LeftInverse L R := by
  have hd : DenseRange e := he.2.2.2.1
  suffices h : L ∘ R = id from fun x ↦ congrFun h x
  apply hd.equalizer (hL.comp hR) continuous_id
  funext x
  change L (R (e x)) = e x
  by_contra hn
  obtain ⟨Z, _, j, hj, ε, hε, hit⟩ := exists_metric_test
    (mem_nhds_uniformity_iff_right.mp (isOpen_compl_singleton.mem_nhds hn))
  obtain ⟨d, hc, hz, hb⟩ := common A he a b j hj
  let F (m : M) := min (dist (j (L m)) (j (e x))) 1
  have hF : Continuous F := ((hj.comp hL).dist continuous_const).min continuous_const
  have bound (m : M) : F m ≤ d m (R (e x)) := by
    refine hd.induction_on (p := fun y ↦ F y ≤ d y (R (e x))) m
      (isClosed_le hF (hc.comp (continuous_id.prodMk continuous_const))) ?_
    intro y
    have h1 : Tendsto (fun i ↦ min (dist (j (e ((a i).val * y * (b i).val))) (j (e x))) 1)
        p.toFilter (𝓝 (F (e y))) :=
      ((hj.continuousAt.tendsto.comp (hl y)).dist tendsto_const_nhds).min tendsto_const_nhds
    have h2 := (hc.tendsto (e y, R (e x))).comp
      (tendsto_const_nhds.prodMk_nhds (hr x))
    apply le_of_tendsto_of_tendsto h1 h2
    filter_upwards with i
    have h := hb i y ((a i).val⁻¹ * x * (b i).val⁻¹)
    simpa only [mul_assoc, inv_mul_cancel, mul_one, mul_inv_cancel_left,
      Function.comp_apply] using h
  have h := (bound (R (e x))).trans_lt (show d (R (e x)) (R (e x)) < min ε 1 by
    rw [hz]; positivity)
  exact hit _ _ (unclamp h) rfl rfl

/-- A pointwise ultralimit of two-sided translations is a homeomorphism. -/
public theorem translate :
    ∃ L : M ≃ₜ M, ∀ x : G,
      Tendsto (fun i ↦ e ((a i).val * x * (b i).val)) p.toFilter (𝓝 (L (e x))) := by
  obtain ⟨L, hL, hl⟩ := extend_limit A he p a b
  obtain ⟨R, hR, hr⟩ := extend_limit A he p (fun i ↦ (a i)⁻¹) (fun i ↦ (b i)⁻¹)
  have h₁ := undo A he p a b hL hR hl hr
  have h₂ := undo A he p (fun i ↦ (a i)⁻¹) (fun i ↦ (b i)⁻¹) hR hL hr
    (by simpa using hl)
  exact ⟨⟨⟨L, R, h₂, h₁⟩, hL, hR⟩, hl⟩

end TopologyByExample.OpenProblems.Resolved.PPCompletion
