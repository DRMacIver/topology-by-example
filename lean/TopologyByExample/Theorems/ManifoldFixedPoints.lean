/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointMotion
public import TopologyByExample.Theorems.FixedPointRemoval
import Mathlib.Topology.Instances.Shrink
import Mathlib.Topology.MetricSpace.PiNat

/-!
# Self-maps of closed manifolds of Euler characteristic zero

For a connected compact CW-complex with Euclidean charts of dimension
at least two, first confine the fixed set of a small self-map to one
chart. Its displacement on the boundary has degree zero, so the remaining
fixed points can be removed there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

private theorem small_chart {X E : Type} [MetricSpace X] [NormedAddCommGroup E]
    [NormedSpace ℝ E] {c : E → X} (hc : IsOpenEmbedding c) {ε : ℝ} (hε : 0 < ε) :
    ∃ e : E → X, IsOpenEmbedding e ∧ e 0 = c 0 ∧ ∀ x, dist (e x) (c 0) < ε := by
  obtain ⟨r, hr, hs⟩ := Metric.continuousAt_iff.mp
    (hc.continuous.continuousAt (x := 0)) ε hε
  let b := OpenPartialHomeomorph.univBall (0 : E) r
  have hb : b.source = univ := OpenPartialHomeomorph.univBall_source _ _
  refine ⟨c ∘ b, hc.comp (b.isOpenEmbedding hb),
    congrArg c (OpenPartialHomeomorph.univBall_apply_zero _ _), fun x ↦ hs ?_⟩
  have h := b.map_source (show x ∈ b.source by rw [hb]; exact mem_univ x)
  rw [show b.target = ball 0 r from OpenPartialHomeomorph.univBall_target _ hr] at h
  exact h

/-- A closed connected manifold of dimension at least two with a CW
structure and vanishing Euler characteristic admits arbitrarily small
fixed-point-free self-maps homotopic to the identity. -/
theorem metric_motion (X : Type) [MetricSpace X] [CompactSpace X] [ConnectedSpace X]
    [CWComplexSpace X] (n : ℕ) (hn : 1 ≤ n) (hχ : EulerCharacteristicZeroSpace X)
    (hc : ∀ z : X, ∃ e : (Fin (n + 1) → ℝ) → X, IsOpenEmbedding e ∧ e 0 = z) :
    ∀ ε : ℝ, 0 < ε → ∃ g : C(X, X), g.Homotopic (ContinuousMap.id X) ∧
      (∀ y, dist (g y) y < ε) ∧ ∀ y, g y ≠ y := by
  intro ε hε
  obtain ⟨z⟩ := (inferInstance : Nonempty X)
  obtain ⟨c, h, rfl⟩ := hc z
  obtain ⟨e, he, he₀, he'⟩ := small_chart h (half_pos hε)
  have hk : IsCompact (e '' ball 0 1)ᶜ :=
    (he.isOpenMap _ isOpen_ball).isClosed_compl.isCompact
  have hz : c 0 ∉ (e '' ball 0 1)ᶜ := notMem_compl_iff.mpr
    ⟨0, mem_ball_self zero_lt_one, he₀⟩
  obtain ⟨δ, hδ, hδ'⟩ := chart_control he zero_lt_one
  obtain ⟨f, hi, hs, hm⟩ := move_compact hc hk hz (lt_min hδ hε)
  obtain ⟨F, hF⟩ := hδ' f (fun y ↦ (lt_min_iff.mp (hs y)).1)
  obtain ⟨g, hg, hout, hmap, hg'⟩ := remove_fixed_set hn hχ he f hi hm F
    (fun x hx ↦ (hF x hx).1)
  refine ⟨g, hg, fun y ↦ ?_, hg'⟩
  by_cases hy : y ∈ e '' ball 0 1
  · obtain ⟨v, hv⟩ := hmap hy
    obtain ⟨x, -, rfl⟩ := hy
    rw [← hv]
    exact (dist_triangle_right _ _ (c 0)).trans_lt
      ((add_lt_add (he' v) (he' x)).trans_eq (add_halves ε))
  rw [hout y hy]
  exact (lt_min_iff.mp (hs y)).2

/-- The converse uses only the Lefschetz theorem for compact CW-complexes.
It requires neither a manifold structure nor connectedness. -/
theorem eulerCharacteristicZero_of_motion {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [CWComplexSpace X] (f : C(X, X)) (hi : f.Homotopic (ContinuousMap.id X))
    (hf : ∀ y, f y ≠ y) : EulerCharacteristicZeroSpace X := by
  have hz : Lefschetz.number f = 0 := by
    by_contra h
    obtain ⟨x, hx⟩ := Lefschetz.lefschetz f h
    exact hf x hx
  obtain ⟨d, hd⟩ := Lefschetz.cw_finite_homology X
  refine ⟨d + 1, fun n ↦ (hd n).2, fun n ↦ (hd n).1, ?_⟩
  have ht (n : ℕ) : LinearMap.trace ℚ _ (singularHomologyMap ℚ (ContinuousMap.id X) n).hom =
      (Module.finrank ℚ (SingularHomology ℚ X n) : ℚ) := by
    have := (hd n).1
    rw [singularHomologyMap_id]
    exact LinearMap.trace_id ℚ (SingularHomology ℚ X n)
  rw [Lefschetz.number_homotopic hi, Lefschetz.number_eq_sum _ d (fun n ↦ (hd n).2)] at hz
  simp_rw [ht] at hz
  exact_mod_cast hz

/-- The same construction in any universe, using the small model of
a compact metrizable space provided by a Hilbert cube embedding. -/
theorem manifold_motion (X : Type*) [MetricSpace X] [CompactSpace X] [ConnectedSpace X]
    [CWComplexSpace X] (n : ℕ) (hn : 1 ≤ n) (hχ : EulerCharacteristicZeroSpace X)
    (hc : ∀ z : X, ∃ e : (Fin (n + 1) → ℝ) → X, IsOpenEmbedding e ∧ e 0 = z) :
    ∀ ε : ℝ, 0 < ε → ∃ g : C(X, X), g.Homotopic (ContinuousMap.id X) ∧
      (∀ y, dist (g y) y < ε) ∧ ∀ y, g y ≠ y := by
  intro ε hε
  obtain ⟨e, he⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := X)
  have : Small.{0} X := small_of_injective he.injective
  let d : X ≃ₜ Shrink.{0} X := Shrink.homeomorph X
  have := d.compactSpace
  have := d.surjective.connectedSpace d.continuous
  have := (Homeomorph.cwComplexSpace_iff d).mp (by infer_instance)
  have := CWComplexes.cw_compact_metrizable (X := Shrink.{0} X)
  let := TopologicalSpace.metrizableSpaceMetric (Shrink.{0} X)
  have hc' (z : Shrink.{0} X) : ∃ a : (Fin (n + 1) → ℝ) → Shrink.{0} X,
      IsOpenEmbedding a ∧ a 0 = z := by
    obtain ⟨b, hb, hb₀⟩ := hc (d.symm z)
    exact ⟨d ∘ b, d.isOpenEmbedding.comp hb, (congrArg d hb₀).trans (d.apply_symm_apply z)⟩
  obtain ⟨δ, hδ, hsmall⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous d.symm.continuous) ε hε
  obtain ⟨g, hi, hs, hg⟩ := metric_motion _ n hn
    ((Homeomorph.eulerCharacteristicZeroSpace_iff d).mp hχ) hc' δ hδ
  have hh := (ContinuousMap.Homotopic.refl d.symm.toContinuousMap).comp
    (hi.comp (.refl d.toContinuousMap))
  have heq : d.symm.toContinuousMap.comp
      ((ContinuousMap.id _).comp d.toContinuousMap) = ContinuousMap.id X :=
    ContinuousMap.ext fun x ↦ d.symm_apply_apply x
  rw [heq] at hh
  refine ⟨_, hh, ?_, fun y hy ↦ hg (d y) ?_⟩
  · intro y
    have hs' := hsmall (hs (d y))
    rw [d.symm_apply_apply] at hs'
    exact hs'
  exact d.symm.injective (hy.trans (d.symm_apply_apply y).symm)

end TopologyByExample.FixedPointIndex
