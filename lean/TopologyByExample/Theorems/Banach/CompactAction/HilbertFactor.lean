/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.CompactAction.NilpotentFactor
public import TopologyByExample.Theorems.Banach.CompactAction.WeakBallAction
public import TopologyByExample.Theorems.Banach.CompactAction.OrthogonalLimit
import TopologyByExample.Theorems.Banach.Reflexivity.LpSeparable

/-!
# A compact metric factor without a Hilbert representation

On the weak unit ball of the Hilbert sum of two copies of ℓ², collapse
the ball of radius 9/25. The weak operator limit of explicit orthogonal
involutions shrinks norms by 3/5. Its square therefore has constant
image in the factor, while its first iterate distinguishes a unit vector
from zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Filter Topology TopologicalSpace Set WithLp

namespace TopologyByExample.Banach.HilbertFactor

open WeakUnitBall

/-- The weak operator limit acts on the weak ball. -/
def contraction (x : WeakUnitBall H) : WeakUnitBall H :=
  point (shrink (vec x)) (by rw [norm_shrink]; linarith [norm_vec_le x])

/-- The contraction shrinks all norms by 3/5. -/
theorem norm_contraction (x : WeakUnitBall H) :
    ‖vec (contraction x)‖ = (3 / 5 : ℝ) * ‖vec x‖ := norm_shrink _

/-- The involutions converge pointwise on the weak ball. -/
theorem tendsto_involution (x : WeakUnitBall H) :
    Tendsto (fun n ↦ act (involution n) x) atTop (𝓝 (contraction x)) :=
  tendsto_of_inner fun v ↦ tendsto_inner_involution (vec x) v

private theorem exists_unit : ∃ x : WeakUnitBall H, ‖vec x‖ = 1 := by
  let u : K := lp.single 2 0 1
  have hu : ‖u‖ = 1 := (lp.norm_single (E := fun _ : ℤ ↦ ℝ) (p := 2)
    (by norm_num) 0 1).trans norm_one
  let v : H := toLp 2 (u, 0)
  have hv : ‖v‖ = 1 := by
    apply (sq_eq_sq₀ (norm_nonneg _) zero_le_one).mp
    rw [prod_norm_sq_eq_of_L2]
    simp only [v, toLp_fst, toLp_snd, norm_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
      zero_pow, hu, add_zero]
  exact ⟨point v hv.le, hv⟩

/-- A compact metrizable Hilbert model can have a compact metrizable
equivariant factor admitting no Hilbert model. -/
theorem exists_factor :
    ∃ (G X Y : Type) (_ : Group G) (_ : TopologicalSpace G) (_ : TopologicalSpace X)
      (_ : TopologicalSpace Y) (a : G → X → X) (b : G → Y → Y) (q : X → Y),
      IsTopologicalGroup G ∧ T2Space G ∧ CompactSpace X ∧ MetrizableSpace X ∧
      CompactSpace Y ∧ MetrizableSpace Y ∧ IsContinuousAction a ∧ HasHilbertModel a ∧
      IsContinuousAction b ∧ Continuous q ∧ Function.Surjective q ∧
      (∀ g x, q (a g x) = b g (q x)) ∧ ¬HasHilbertModel b := by
  let G := H ≃ₗᵢ[ℝ] H
  let : TopologicalSpace G := ⊥
  have : DiscreteTopology G := ⟨rfl⟩
  have : SeparableSpace K := separableSpace_lp_sum (fun _ : ℤ ↦ ℝ) (p := 2) (by simp)
  have : CompactSpace (WeakUnitBall H) := WeakUnitBall.compactSpace
  have : MetrizableSpace (WeakUnitBall H) := WeakUnitBall.metrizableSpace
  let s := {z : WeakUnitBall H | ‖vec z‖ ≤ 9 / 25}
  have hi (g : G) : MapsTo (act g) s s := by
    intro x hx
    exact (g.norm_map (vec x)).trans_le hx
  have hs (x : WeakUnitBall H) : contraction (contraction x) ∈ s := by
    change ‖vec (contraction (contraction x))‖ ≤ 9 / 25
    rw [norm_contraction, norm_contraction]
    linarith [norm_vec_le x]
  have hx : ∃ x : WeakUnitBall H, contraction x ∉ s := by
    obtain ⟨x, hu⟩ := exists_unit
    refine ⟨x, ?_⟩
    change ¬‖vec (contraction x)‖ ≤ 9 / 25
    rw [norm_contraction, hu]
    norm_num
  have ha : IsContinuousAction (G := G) (act (E := H)) := WeakUnitBall.isContinuousAction
  obtain ⟨Y, _, b, q, _, _, hb, hq, hqs, he, hm⟩ :=
    ha.exists_nonHilbert_factor (isClosed_norm_le _) hi involution_inv tendsto_involution hs hx
  obtain ⟨π, α, hα⟩ := WeakUnitBall.exists_model (H := H)
  exact ⟨G, WeakUnitBall H, Y, inferInstance, inferInstance, inferInstance, inferInstance, act, b,
    q, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    ha, ⟨H, inferInstance, inferInstance, inferInstance, π, α, hα⟩, hb, hq, hqs, he, hm⟩

end TopologyByExample.Banach.HilbertFactor
