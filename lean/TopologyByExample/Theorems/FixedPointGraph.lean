/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointChart
public import TopologyByExample.Theorems.FixedPointDegree

/-!
# The local obstruction at a radial fixed point

Two coordinate charts meeting at their origins give continuous maps in both
directions on the ambient spaces. A projection onto the first chart can be
chosen to use the second coordinate near the origin. This identifies the
local Lefschetz term of the map with the degree of its direction map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology Filter
open scoped OnePoint

namespace TopologyByExample.FixedPointIndex

variable {X E : Type} [TopologicalSpace X] [T2Space X] [NormalSpace X]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]
  [TietzeExtension.{0, 0} E] {e : E → X}

private theorem coordinate_projection (he : IsOpenEmbedding e)
    (w : C(X, E)) (v : C(OnePoint E, E))
    (hw : ∀ x ∈ closedBall (0 : E) 1, w (e x) = x)
    (hv : ∀ x ∈ closedBall (0 : E) 1, v ↑x = x) :
    ∃ p : C(X × OnePoint E, X), (∀ x, p (x, ↑(w x)) = x) ∧
      ∀ᶠ z in 𝓝 (e 0, (↑(0 : E) : OnePoint E)), p z = e (v z.2) := by
  let G : C(OnePoint E × E, X) :=
    ⟨fun y ↦ e (y.2 + cutoff y.2 • (v y.1 - y.2)), he.continuous.comp
      (continuous_snd.add ((cutoff.continuous.comp continuous_snd).smul
        ((v.continuous.comp continuous_fst).sub continuous_snd)))⟩
  have hG (y : OnePoint E) (x : E) (hx : ‖x‖ = 1) :
      G (y, x) = (ContinuousMap.snd : C(OnePoint E × X, X)) (y, e x) := by
    change e (x + cutoff x • (v y - x)) = e x
    rw [cutoff_unit hx, zero_smul, add_zero]
  obtain ⟨q, hq, hr⟩ := paste he .snd G hG
  refine ⟨⟨fun y ↦ q y.swap, q.continuous.comp continuous_swap⟩, ?_, ?_⟩
  · intro u
    by_cases hu : u ∈ e '' ball 0 1
    · obtain ⟨x, hx, rfl⟩ := hu
      have hl := ball_subset_closedBall hx
      change q (↑(w (e x)), e x) = _
      rw [hq _ x (mem_closedBall_zero_iff.mp hl), hw x hl]
      change e (x + cutoff x • (v ↑x - x)) = e x
      rw [hv x hl, sub_self, smul_zero, add_zero]
    exact hr _ _ hu
  · have hU : e '' ball 0 (1/2) ∈ 𝓝 (e 0) :=
      (he.isOpenMap _ isOpen_ball).mem_nhds ⟨0, mem_ball_self (by norm_num), rfl⟩
    filter_upwards [continuousAt_fst.preimage_mem_nhds hU] with z hz
    obtain ⟨x, hx, heq⟩ := hz
    have hl := (mem_ball_zero_iff.mp hx).le
    change q (z.2, z.1) = _
    rw [← heq, hq _ _ (by linarith)]
    change e (x + cutoff x • (v z.2 - x)) = e (v z.2)
    rw [cutoff_small hl, one_smul, add_sub_cancel]

variable [Nontrivial E] [CompactSpace X] [CWComplexSpace X]

private theorem compare_radial [CWComplexSpace (OnePoint E)] (he : IsOpenEmbedding e)
    (φ : C(sphere (0 : E) 1, sphere (0 : E) 1)) (f : C(X, X))
    (hφ : ∀ᶠ x in 𝓝 (0 : E), f (e x) = e (expand φ x)) :
    ∃ I : Lefschetz.Index X, Lefschetz.number (model φ) =
      I.eval {e 0} f + Lefschetz.number (ContinuousMap.const (OnePoint E) ∞) := by
  obtain ⟨w, hw⟩ := inverse_on_compact he (isCompact_closedBall 0 1)
  obtain ⟨v, hv⟩ := inverse_on_compact OnePoint.isOpenEmbedding_coe
    (isCompact_closedBall (0 : E) 1)
  obtain ⟨p, hp, hq⟩ := coordinate_projection he w v hw hv
  let a : C(X, OnePoint E) := ⟨fun x ↦ ↑(w x), OnePoint.continuous_coe.comp w.continuous⟩
  let b : C(OnePoint E, X) := ⟨fun y ↦ e (v y), he.continuous.comp v.continuous⟩
  have hb (x : E) (hx : x ∈ closedBall (0 : E) 1) : b ↑x = e x := congrArg e (hv x hx)
  have ha (x : E) (hx : x ∈ closedBall (0 : E) 1) : a (e x) = ↑x :=
    congrArg ((↑) : E → OnePoint E) (hw x hx)
  have hz : (0 : E) ∈ closedBall 0 1 := mem_closedBall_self zero_le_one
  apply Lefschetz.number_compare_at f _ a b p (e 0) ∞ hp _ _ _ _ _ (model_infty φ)
  · rw [ha 0 hz, hb 0 hz]
  · rw [ha 0 hz]
    exact OnePoint.coe_ne_infty _
  · rwa [ha 0 hz]
  · rw [ha 0 hz, OnePoint.nhds_coe_eq, eventually_map]
    have hk : closedBall (0 : E) 1 ∈ 𝓝 (0 : E) := closedBall_mem_nhds _ zero_lt_one
    have ht := (expand φ).continuous.tendsto 0
    rw [expand_zero] at ht
    filter_upwards [hφ, hk, ht hk] with u hu hu' hu''
    rw [hb u hu', hu, model_small φ (mem_closedBall_zero_iff.mp hu'), hb _ hu'', ha _ hu'']
    exact ⟨rfl, rfl⟩
  · intro y hy
    rw [ha 0 hz]
    exact (model_fixed φ y hy).symm

/-- A radial fixed point with vanishing local contribution to every
additive assignment has direction map of degree zero. -/
theorem radial_degree_zero_of_eval {n : ℕ} (hn : 1 ≤ n)
    {c : (Fin (n + 1) → ℝ) → X} (hc : IsOpenEmbedding c)
    (φ : C(sphere (0 : Fin (n + 1) → ℝ) 1, sphere (0 : Fin (n + 1) → ℝ) 1))
    (f : C(X, X)) (hf : ∀ I : Lefschetz.Index X, I.eval {c 0} f = 0)
    (hφ : ∀ᶠ x in 𝓝 (0 : Fin (n + 1) → ℝ), f (c x) = c (expand φ x)) :
    singularHomologyMap ℚ φ n = 0 := by
  have : CWComplexSpace (OnePoint (Fin (n + 1) → ℝ)) :=
    (Homeomorph.cwComplexSpace_iff (Lefschetz.compactifiedChart _)).mpr
      (CWManifolds.euclSphere_cwComplexSpace _ (by omega))
  apply direction_degree_zero hn
  apply Lefschetz.sphere_degree_zero (by omega) (Lefschetz.compactifiedChart _) _ ∞
  obtain ⟨I, hI⟩ := compare_radial hc φ f hφ
  rw [hI, hf I, zero_add]

/-- On a compact CW-complex of Euler characteristic zero, the direction map of a
radial fixed point has degree zero if it is the only fixed point of a self-map
homotopic to the identity. -/
theorem radial_degree_zero {n : ℕ} (hn : 1 ≤ n) (hχ : EulerCharacteristicZeroSpace X)
    {c : (Fin (n + 1) → ℝ) → X} (hc : IsOpenEmbedding c)
    (φ : C(sphere (0 : Fin (n + 1) → ℝ) 1, sphere (0 : Fin (n + 1) → ℝ) 1))
    (f : C(X, X)) (hi : f.Homotopic (ContinuousMap.id X)) (hf : ∀ x, f x = x → x = c 0)
    (hφ : ∀ᶠ x in 𝓝 (0 : Fin (n + 1) → ℝ), f (c x) = c (expand φ x)) :
    singularHomologyMap ℚ φ n = 0 := by
  apply radial_degree_zero_of_eval hn hc φ f _ hφ
  intro I
  rw [I.support (fun x hx ↦ hf x hx), Lefschetz.number_homotopic hi,
    Lefschetz.number_id_zero hχ]

end TopologyByExample.FixedPointIndex
