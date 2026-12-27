/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Universal.Holder
public import TopologyByExample.Theorems.Banach.HomeomorphismGroup
public import Mathlib.Topology.MetricSpace.Pseudo.Constructions

/-!
# Embedding a metric group into homeomorphisms of Hölder functions

Given a bounded right invariant metric, precomposition with a right
translation gives a compact-open continuous representation by
homeomorphisms. Translates of truncated distance functions recover
the metric by evaluation, so the representation is an embedding.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Banach

/-- A continuous map is an embedding if every distance function on the
domain is induced by a continuous real function on the codomain. -/
theorem isEmbedding_of_dist {X Y : Type*} [MetricSpace X] [TopologicalSpace Y]
    {e : X → Y} (he : Continuous e)
    (hp : ∀ x, ∃ p : Y → ℝ, Continuous p ∧ ∀ z, p (e z) = dist z x) : IsEmbedding e := by
  refine ⟨isInducing_iff_nhds.mpr fun x ↦ le_antisymm he.continuousAt.tendsto.le_comap ?_, ?_⟩
  · intro U hU
    obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp hU
    obtain ⟨p, hc, heq⟩ := hp x
    refine mem_comap.mpr ⟨p ⁻¹' Iio r, hc.continuousAt.preimage_mem_nhds ?_, ?_⟩
    · exact gt_mem_nhds (by simpa [heq] using hr)
    · exact fun z hz ↦ hs (Metric.mem_ball.mpr ((heq z) ▸ hz))
  · intro x y hxy
    obtain ⟨p, _, heq⟩ := hp y
    exact dist_eq_zero.mp (by rw [← heq, hxy, heq, dist_self])

namespace holderCube

variable {G : Type*} [Group G] [MetricSpace G]
    (hd : ∀ x y z : G, dist (x * z) (y * z) = dist x y)

/-- Precomposition with right translation in the first variable. -/
def shift (g : G) (f : holderCube (G × ℕ)) : holderCube (G × ℕ) :=
  ⟨fun x ↦ f.val (x.1 * g, x.2), fun _ ↦ f.property.1 _, fun x y ↦ by
    simpa only [Prod.dist_eq, hd] using f.property.2 (x.1 * g, x.2) (y.1 * g, y.2)⟩

/-- Right translation by the identity induces the identity. -/
theorem shift_one (f : holderCube (G × ℕ)) : shift hd 1 f = f := by
  ext x
  simp [shift]

/-- Precomposition converts the right action into a left action. -/
theorem shift_mul (g h : G) (f : holderCube (G × ℕ)) :
    shift hd (g * h) f = shift hd g (shift hd h f) := by
  ext x
  simp [shift, mul_assoc]

variable [IsTopologicalGroup G]

/-- Translation depends continuously on both the function and the group element. -/
theorem continuous_shift :
    Continuous (fun p : G × holderCube (G × ℕ) ↦ shift hd p.1 p.2) := by
  refine Continuous.subtype_mk (continuous_pi fun x ↦ ?_) _
  exact continuous_eval (F := Prod.snd) continuous_snd
    ((continuous_const.mul continuous_fst).prodMk continuous_const)

/-- Transport the action to a homeomorphic space. -/
def representation {Y : Type*} [TopologicalSpace Y] (e : holderCube (G × ℕ) ≃ₜ Y) :
    G →* (Y ≃ₜ Y) where
  toFun g :=
    { toFun y := e (shift hd g (e.symm y))
      invFun y := e (shift hd g⁻¹ (e.symm y))
      left_inv y := by simp [← shift_mul, shift_one]
      right_inv y := by simp [← shift_mul, shift_one]
      continuous_toFun := e.continuous.comp
        ((continuous_shift hd).comp (continuous_const.prodMk e.symm.continuous))
      continuous_invFun := e.continuous.comp
        ((continuous_shift hd).comp (continuous_const.prodMk e.symm.continuous)) }
  map_one' := Homeomorph.ext fun y ↦ by simp [shift_one]
  map_mul' g h := Homeomorph.ext fun y ↦ by simp [shift_mul]

attribute [local instance] homeomorphTopology

/-- The compact-open topology of the representation recovers the original
group topology if the right invariant metric is at most one. -/
theorem isEmbedding_representation {Y : Type*} [TopologicalSpace Y]
    (e : holderCube (G × ℕ) ≃ₜ Y) (hb : ∀ x y : G, dist x y ≤ 1) :
    IsEmbedding (representation hd e) := by
  apply isEmbedding_of_dist
  · rw [isEmbedding_toContinuousMap.continuous_iff]
    apply ContinuousMap.continuous_of_continuous_uncurry
    exact e.continuous.comp ((continuous_shift hd).comp
      (continuous_fst.prodMk (e.symm.continuous.comp continuous_snd)))
  · intro x
    let v := e (probe (x, 0))
    let p (h : Y ≃ₜ Y) := ((e.symm (h v)).val (1, 0)) ^ 2
    have hc : Continuous (fun h : Y ≃ₜ Y ↦ h v) :=
      (show Continuous (fun f : C(Y, Y) ↦ f v) from continuous_eval_const v).comp
        isEmbedding_toContinuousMap.continuous
    refine ⟨p, ?_, fun y ↦ ?_⟩
    · exact ((continuous_apply (1, 0)).comp (continuous_subtypeVal.comp
        (e.symm.continuous.comp hc))).pow 2
    · change ((e.symm (e (shift hd y (e.symm (e (probe (x, 0))))))).val (1, 0)) ^ 2 = _
      have hl : √(dist y x) ≤ 1 := (Real.sqrt_le_left zero_le_one).mpr (by simpa using hb y x)
      simp [shift, probe, min_eq_left hl, Real.sq_sqrt dist_nonneg]

end holderCube

end TopologyByExample.Banach
