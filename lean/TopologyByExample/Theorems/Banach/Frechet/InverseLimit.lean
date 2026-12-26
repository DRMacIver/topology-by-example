/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Frechet.Tower
public import TopologyByExample.Theorems.Banach.Frechet.Limit

/-!
# A limit theorem for sequences of near-homeomorphisms

Suppose X embeds as a closed subset of a countable product. The coordinate
maps have dense image and commute with nonexpansive near-homeomorphisms
between successive factors. Then X is homeomorphic to the first factor.
Completeness of each factor replaces compactness in the limit argument.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Banach.Frechet

variable {Y : ℕ → Type*} [∀ n, MetricSpace (Y n)] [∀ n, CompleteSpace (Y n)]
  {X : Type*} [TopologicalSpace X] (p : ∀ n, X → Y n) (T : ∀ n, Y (n + 1) → Y n)

omit [TopologicalSpace X] in
theorem recover_level (hl : ∀ n, LipschitzWith 1 (T n))
    (hp : ∀ n x, T n (p (n + 1) x) = p n x) (e : ∀ n, Y n ≃ₜ Y 0)
    (he : ∀ n y, dist ((e n).symm y) (T n ((e (n + 1)).symm y)) ≤ 1 / (2 : ℝ) ^ n)
    {f : X → Y 0} (hf : TendstoUniformly (fun n ↦ e n ∘ p n) f atTop) (k : ℕ) :
    ∃ g : Y 0 → Y k, Continuous g ∧ ∀ x, g (f x) = p k x := by
  let b (m : ℕ) := back T k m ∘ (e (k + m)).symm
  have hc (m : ℕ) : Continuous (b m) :=
    (back_lipschitz T hl k m).continuous.comp (e _).symm.continuous
  have hd (m : ℕ) (y : Y 0) : dist (b m y) (b (m + 1) y) ≤ 1 / (2 : ℝ) ^ m := by
    have hle := (back_lipschitz T hl k m).dist_le_mul
      ((e (k + m)).symm y) (T (k + m) ((e (k + m + 1)).symm y))
    rw [NNReal.coe_one, one_mul] at hle
    refine hle.trans ((he _ _).trans ?_)
    exact one_div_le_one_div_of_le (by positivity)
      (pow_le_pow_right₀ (by norm_num) (Nat.le_add_left m k))
  obtain ⟨g, hg, hu⟩ := geometric_limit b hc hd
  refine ⟨g, hg, fun x ↦ ?_⟩
  have ht : Tendsto (fun m : ℕ ↦ k + m) atTop atTop := by
    simpa only [Nat.add_comm k] using tendsto_add_atTop_nat k
  apply tendsto_nhds_unique (hu.tendsto_comp hg.continuousAt ((hf.tendsto_at x).comp ht))
  refine tendsto_const_nhds.congr' (Eventually.of_forall fun m ↦ ?_)
  change p k x = back T k m ((e (k + m)).symm (e (k + m) (p (k + m) x)))
  rw [Homeomorph.symm_apply_apply, back_apply T hp]

/-- A complete metric inverse sequence of nonexpansive near-homeomorphisms
has the homeomorphism type of its first space whenever the coordinate
images are dense. It suffices to have a closed subspace of the limit. -/
theorem homeomorph_of_inverse_sequence
    (hc : IsClosedEmbedding (fun x n ↦ p n x)) (hd : ∀ n, DenseRange (p n))
    (hl : ∀ n, LipschitzWith 1 (T n)) (hp : ∀ n x, T n (p (n + 1) x) = p n x)
    (hn : ∀ n, IsNearHomeomorphism (T n)) : Nonempty (X ≃ₜ Y 0) := by
  obtain ⟨e, he⟩ := exists_identifications T hn
  have hpc (n : ℕ) : Continuous (p n) := (continuous_apply n).comp hc.continuous
  have hu (n : ℕ) (x : X) :
      dist (e n (p n x)) (e (n + 1) (p (n + 1) x)) ≤ 1 / (2 : ℝ) ^ n := by
    rw [← hp n x]
    exact (he n).1 _
  obtain ⟨f, hf, ht⟩ := geometric_limit (fun n ↦ e n ∘ p n)
    (fun n ↦ (e n).continuous.comp (hpc n)) hu
  have hfd := denseRange_of_uniform_limit ht fun n ↦
    (e n).surjective.denseRange.comp (hd n) (e n).continuous
  choose g hg hgf using recover_level p T hl hp e (fun n ↦ (he n).2) ht
  obtain ⟨i, -⟩ := exists_homeomorph_of_recovery hc hf hfd
    (continuous_pi hg) (fun x ↦ funext fun k ↦ hgf k x)
  exact ⟨i⟩

end TopologyByExample.Banach.Frechet
