/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.General.Absorption
public import TopologyByExample.Theorems.Banach.General.ProductPowers
public import TopologyByExample.Theorems.Banach.Sequence.Convergence
public import TopologyByExample.Theorems.Banach.Shrinking.CountableProjection

/-!
# Countable products and their Banach sums

The norm graph embeds the ℓᵖ sum in the product times a line. The
product can accommodate this line. In the other direction the sum
absorbs each coordinate and hence the entire product. No assumption
on the cofinality of the supremum of the densities is needed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach

open Cardinals Frechet

universe u v w z

open scoped ENNReal

variable {Y : ℕ → Type u} [∀ i, NormedAddCommGroup (Y i)]
  [∀ i, NormedSpace ℝ (Y i)] [∀ i, CompleteSpace (Y i)] {p : ℝ≥0∞} [Fact (1 ≤ p)]

/-- The Banach sum absorbs its countably many factors simultaneously. -/
theorem near_fst_lp_prod [∀ i, Nontrivial (Y i)] :
    IsNearHomeomorphism (@Prod.fst (lp Y p) (∀ i, Y i)) := by
  apply Shrinking.PrefixMap.near_fst_pi
  intro i
  apply near_fst_of_lift_density_le infiniteDimensional_lp
  exact lift_density_le_of_isEmbedding (lp.isometry_single (E := Y) (p := p) i).isEmbedding

/-- The full product is homeomorphic to the ℓᵖ sum for every finite
exponent in the Banach range, even for varying nonseparable factors. -/
theorem homeomorph_pi_lp (hi : ∀ i, ¬ FiniteDimensional ℝ (Y i)) (hp : p ≠ ∞) :
    Nonempty ((∀ i, Y i) ≃ₜ lp Y p) := by
  let P := ∀ i, Y i
  have : ∀ i, Nontrivial (Y i) := fun i ↦ Shrinking.nontrivial_of_infinite (hi i)
  let a : P × Lines ≃ₜ P := (pairProducts Y (fun _ ↦ ℝ)).trans
    (Homeomorph.piCongrRight fun i ↦ (homeomorph_prod_separable (F := ℝ) (hi i)).some)
  let g : P × ℝ → P × Lines := fun q ↦ (q.1, fun _ ↦ q.2)
  have hg : IsEmbedding g := by
    have l : LeftInverse (fun q : P × Lines ↦ (q.1, q.2 0)) g := fun _ ↦ rfl
    exact l.isEmbedding (continuous_fst.prodMk ((continuous_apply 0).comp continuous_snd))
      (continuous_fst.prodMk (continuous_pi fun _ ↦ continuous_snd))
  obtain ⟨e, -⟩ := near_fst_lp_prod (Y := Y) (p := p) univ isOpen_univ fun _ ↦ mem_univ _
  exact homeomorph_of_banach_absorption infiniteDimensional_lp a (near_fst_self_pi hi)
    (a.isEmbedding.comp (hg.comp (isEmbedding_normGraph hp))) e

end TopologyByExample.Banach
