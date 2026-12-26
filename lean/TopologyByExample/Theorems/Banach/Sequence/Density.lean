/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.CountableDensity
public import TopologyByExample.Cardinals.MetricCellularity

/-!
# Density character of ℓᵖ and c₀

Coordinate axes give a separated family regardless of the exponent.
For finite exponents this and the density of a single coordinate are
the only obstructions. The mass homeomorphism gives the c₀ formula.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach

open Cardinal Cardinals
open scoped ENNReal ZeroAtInfty lp

universe u v w z

variable {I : Type u} {Y : I → Type v} [∀ i, NormedAddCommGroup (Y i)]
  {p : ℝ≥0∞} [Fact (1 ≤ p)]

/-- Each coordinate embeds isometrically in the full sum. -/
theorem lift_density_le_lp (i : I) :
    lift.{u} (density (Y i)) ≤ density (lp Y p) := by
  classical
  have h := lift_density_le_of_isEmbedding (lp.isometry_single (E := Y) (p := p) i).isEmbedding
  rwa [lift_umax.{v, u}, lift_id'.{v, u}] at h

/-- Separated vectors give the index lower bound, including for ℓ∞. -/
theorem lift_mk_le_density_lp [∀ i, Nontrivial (Y i)] [∀ i, NormedSpace ℝ (Y i)] :
    lift.{v} #I ≤ density (lp Y p) := by
  classical
  choose x hx using fun i ↦ exists_norm_eq (Y i) (show (0 : ℝ) ≤ 1 from zero_le_one)
  let f (i : ULift.{v} I) : lp Y p := lp.single p i.down (x i.down)
  rw [← mk_uLift, ← cellularity_eq_density]
  apply mk_le_cellularity_of_separated f zero_lt_one
  intro i j hij
  rw [dist_eq_norm]
  refine le_trans ?_ (lp.norm_apply_le_norm
    (zero_lt_one.trans_le (Fact.out : 1 ≤ p)).ne' (f i - f j) i.down)
  have hne : i.down ≠ j.down := fun h ↦ hij (ULift.ext h)
  simp [f, Pi.single_eq_of_ne hne, hx]

variable (I) (E : Type v) [NormedAddCommGroup E] [NormedSpace ℝ E] [Nontrivial E]

/-- Density of nonempty constant sums in the range 1 ≤ p < ∞. -/
theorem density_lp [Nonempty I] (hp : p ≠ ∞) :
    density ℓ^p(I, E) = max (lift.{v} #I) (lift.{u} (density E)) :=
  le_antisymm (density_lp_le E I hp)
    (max_le lift_mk_le_density_lp (lift_density_le_lp (Classical.arbitrary I)))

/-- The corresponding formula for vector-valued c₀. -/
theorem density_c0 [TopologicalSpace I] [DiscreteTopology I] [Nonempty I] :
    density C₀(I, E) = max (lift.{v} #I) (lift.{u} (density E)) := by
  let e : ℓ¹(I, E) ≃ₜ C₀(I, E) := massHomeomorph
  rw [← density_homeomorph e, density_lp I E ENNReal.one_ne_top]

end TopologyByExample.Banach
