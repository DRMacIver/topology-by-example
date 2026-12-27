/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.General.BlockLimit
public import TopologyByExample.Theorems.Banach.General.ApproximateSplitting

/-!
# An inverse sequence homeomorphic to the product of its levels

The finite products approximate the levels in both directions.
Completeness supplies uniform limits coordinate by coordinate.
Reconstructing all original coordinates continuously identifies the
resulting dense image with a closed subspace of the product.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach.Frechet

open Cardinals Frechet

universe u v w z

variable {Y : ℕ → Type*} [∀ n, MetricSpace (Y n)] (T : ∀ n, Y (n + 1) → Y n)
  [∀ n, Zero (Y n)] [∀ n, CompleteSpace (Y n)]
  {X : Type*} (p : ∀ n, X → Y n)

theorem recover_product_level (hl : ∀ n, LipschitzWith 1 (T n))
    (hp : ∀ n x, T n (p (n + 1) x) = p n x) (e : ∀ n, Y n ≃ₜ Block Y n)
    (he : Splittings T e) {f : X → ∀ i, Y i}
    (hf : ∀ k, TendstoUniformly (fun n x ↦ Block.fill n (e n (p n x)) k)
      (fun x ↦ f x k) atTop) (k : ℕ) :
    ∃ g : (∀ i, Y i) → Y k, Continuous g ∧ ∀ x, g (f x) = p k x := by
  let b (m : ℕ) := back T k m ∘ (e (k + m)).symm ∘ Block.take (k + m)
  have hc (m : ℕ) : Continuous (b m) := (back_lipschitz T hl k m).continuous.comp
    ((e _).symm.continuous.comp (Block.continuous_take _))
  have hd (m : ℕ) (y : ∀ i, Y i) : dist (b m y) (b (m + 1) y) ≤ 1 / (2 : ℝ) ^ m := by
    have hle := (back_lipschitz T hl k m).dist_le_mul
      ((e (k + m)).symm (Block.take (k + m) y))
      (T (k + m) ((e (k + m + 1)).symm (Block.take (k + m + 1) y)))
    rw [NNReal.coe_one, one_mul] at hle
    refine hle.trans (((he _).2 y).trans ?_)
    exact one_div_le_one_div_of_le (by positivity)
      (pow_le_pow_right₀ (by norm_num) (Nat.le_add_left m k))
  obtain ⟨g, hg, hu⟩ := geometric_limit b hc hd
  refine ⟨g, hg, fun x ↦ ?_⟩
  have ht : Tendsto (fun m : ℕ ↦ k + m) atTop atTop := by
    simpa only [Nat.add_comm k] using tendsto_add_atTop_nat k
  have ht' : Tendsto (fun n ↦ Block.fill n (e n (p n x))) atTop (𝓝 (f x)) :=
    tendsto_pi_nhds.mpr fun i ↦ (hf i).tendsto_at x
  apply tendsto_nhds_unique (hu.tendsto_comp hg.continuousAt (ht'.comp ht))
  refine tendsto_const_nhds.congr' (Eventually.of_forall fun m ↦ ?_)
  simp only [b, comp_apply, Block.take_fill, Homeomorph.symm_apply_apply, back_apply T hp]

/-- A tower of nonexpansive maps that split up to arbitrarily small
error has the product as its inverse limit. -/
theorem homeomorph_product_of_splittings [TopologicalSpace X]
    (hc : IsClosedEmbedding (fun x n ↦ p n x)) (hd : ∀ n, DenseRange (p n))
    (hl : ∀ n, LipschitzWith 1 (T n)) (hp : ∀ n x, T n (p (n + 1) x) = p n x)
    (hn : SplitsFinely T) : Nonempty (X ≃ₜ (∀ i, Y i)) := by
  obtain ⟨e, he⟩ := SplitsFinely.exists_splittings T hn
  let a (n : ℕ) := e n ∘ p n
  have ha (n : ℕ) : Continuous (a n) :=
    (e n).continuous.comp ((continuous_apply n).comp hc.continuous)
  have hu (n : ℕ) (x : X) :
      dist (a n x) (Block.drop n (a (n + 1) x)) ≤ 1 / (2 : ℝ) ^ n := by
    simp only [a, comp_apply, ← hp n x]
    exact (he n).1 _
  obtain ⟨f, hf, ht⟩ := Block.exists_limit a ha hu
  have hfd := Block.denseRange_of_limit a (fun n ↦
    (e n).surjective.denseRange.comp (hd n) (e n).continuous) ht
  choose g hg hgf using recover_product_level T p hl hp e he ht
  obtain ⟨i, -⟩ := exists_homeomorph_of_recovery hc hf hfd
    (continuous_pi hg) (fun x ↦ funext fun k ↦ hgf k x)
  exact ⟨i⟩

end TopologyByExample.Banach.Frechet
