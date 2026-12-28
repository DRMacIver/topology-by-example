/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.Density
public import TopologyByExample.Theorems.Banach.Shrinking.Density

/-!
# Density of sums with varying coefficients

For finite exponents the density is bounded above using a dense
family in each summand. A summand isometrically embeds in the sum.
One separated vector per coordinate gives the remaining lower bound.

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
  [∀ i, NormedSpace ℝ (Y i)] {p : ℝ≥0∞} [Fact (1 ≤ p)]

theorem density_lp_le_of_bounds (hp : p ≠ ∞)
    {κ : Cardinal.{max u v}} (hk : ℵ₀ ≤ κ) (hc : lift.{v} #I ≤ κ)
    (h : ∀ i, lift.{u} (density (Y i)) ≤ κ) : density (lp Y p) ≤ κ := by
  classical
  choose D hd hd' using fun i ↦ exists_dense_mk_le_density (Y i)
  let L (i) := lp.singleContinuousLinearMap ℝ Y p i
  let g (a : Σ i, D i) := L a.1 a.2
  let S := Submodule.span ℝ (range g)
  have hm (i : I) (x : Y i) : L i x ∈ S.topologicalClosure := by
    have hs : D i ⊆ L i ⁻¹' (S.topologicalClosure : Set (lp Y p)) := fun y hy ↦
      S.le_topologicalClosure (Submodule.subset_span (show L i y ∈ range g from
        ⟨⟨i, ⟨y, hy⟩⟩, rfl⟩))
    exact closure_minimal hs (S.isClosed_topologicalClosure.preimage (L i).continuous) (hd i x)
  have hs : Dense (S : Set (lp Y p)) := by
    intro x
    apply S.isClosed_topologicalClosure.mem_of_tendsto (lp.hasSum_single hp x)
    exact Filter.Eventually.of_forall fun t ↦ Submodule.sum_mem _ fun i _ ↦ hm i (x i)
  refine (density_le_of_dense_span hs).trans (max_le hk (mk_range_le.trans ?_))
  rw [mk_sigma]
  exact (sum_le_lift_mk_mul_iSup_lift _).trans
    ((mul_le_mul' hc (ciSup_le' fun i ↦ (lift_le.mpr (hd' i)).trans (h i))).trans_eq
      (mul_eq_self hk))

/-- Exact formula for the density character of an ℓᵖ sum of nonzero
normed spaces. The supremum need not be attained. -/
theorem density_lp_family [∀ i, Nontrivial (Y i)] (hp : p ≠ ∞) :
    density (lp Y p) = max (lift.{v} (card I)) (⨆ i, lift.{u} (density (Y i))) := by
  rw [card, lift_max, lift_aleph0]
  refine le_antisymm (density_lp_le_of_bounds hp ((le_max_left _ _).trans (le_max_left _ _))
    ((le_max_right _ _).trans (le_max_left _ _)) (fun i ↦
      (le_ciSup bddAbove_of_small i).trans (le_max_right _ _))) ?_
  exact max_le (max_le (aleph0_le_density _) lift_mk_le_density_lp)
    (ciSup_le' fun i ↦ lift_density_le_lp i)

end TopologyByExample.Banach
