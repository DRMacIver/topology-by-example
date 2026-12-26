/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpMonolithicBall
public import TopologyByExample.OpenProblems.Resolved.CpMonolithicNetwork

/-!
# Countable additivity of omega-monolithicity for separable function spaces

Suppose one omega-monolithic subspace approximates every function bounded
by two. Clip a countable pointwise dense set to that interval, then choose
countably many uniform approximants in the subspace. The relative closure
of these approximants has a countable network and contains every member
of the subspace bounded by two. Consequently it still approximates all
functions bounded by one.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CpMonolithic

open TkachukCpOpenProblems

variable {X : Type} [TopologicalSpace X]

private def clip (f : CpSpace X) : CpSpace X :=
  ⟨fun x ↦ min 2 (max (-2) (f.val x)), continuous_const.min (continuous_const.max f.property)⟩

private theorem continuous_clip : Continuous (clip (X := X)) := by
  have hi : IsInducing (Subtype.val : CpSpace X → X → ℝ) := ⟨rfl⟩
  exact hi.continuous_iff.mpr (continuous_pi fun x ↦
    continuous_const.min (continuous_const.max ((continuous_apply x).comp hi.continuous)))

private theorem clip_bound (f : CpSpace X) (x : X) : |(clip f).val x| ≤ 2 :=
  abs_le.mpr ⟨le_min (by norm_num) (le_max_left _ _), min_le_left _ _⟩

private theorem clip_eq (f : CpSpace X) (hf : ∀ x, |f.val x| ≤ 2) : clip f = f := by
  refine Subtype.ext (funext fun x ↦ ?_)
  change min 2 (max (-2) (f.val x)) = f.val x
  rw [max_eq_right (abs_le.mp (hf x)).1, min_eq_right (abs_le.mp (hf x)).2]

private theorem separable_ball [SeparableSpace (CpSpace X)] (S : Set (CpSpace X))
    (hs : IsOmegaMonolithic S)
    (h : ∀ f : CpSpace X, (∀ x, |f.val x| ≤ 2) → ∀ ε : ℝ, 0 < ε →
      ∃ g ∈ S, ∀ x, |g.val x - f.val x| < ε) :
    HasCountableNetwork (CpSpace X) := by
  obtain ⟨D, hd, hdense⟩ := exists_countable_dense (CpSpace X)
  have : Countable D := hd.to_subtype
  choose g hg he using fun (p : D × ℕ) ↦ h (clip p.1.val) (clip_bound p.1.val)
    (1 / (p.2 + 1 : ℝ)) Nat.one_div_pos_of_nat
  let u (p : D × ℕ) : S := ⟨g p, hg p⟩
  let A := range u
  let B := Subtype.val '' (closure A)
  have hB : HasCountableNetwork B :=
    subnetwork (IsEmbedding.subtypeVal.homeomorphImage (closure A)).symm.isEmbedding
      (hs A (countable_range u))
  have hcl : clip '' D ⊆ closure (Subtype.val '' A) := by
    rintro _ ⟨f, hf, rfl⟩
    let d : D := ⟨f, hf⟩
    have ht : Tendsto (fun n ↦ g (d, n)) atTop (𝓝 (clip f)) := by
      have hi : IsInducing (Subtype.val : CpSpace X → X → ℝ) := ⟨rfl⟩
      refine hi.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr fun x ↦ Metric.tendsto_nhds.mpr
        fun ε hε ↦ ?_)
      filter_upwards [(tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually_lt_const
        hε] with n hn
      change dist ((g (d, n)).val x) ((clip f).val x) < ε
      rw [Real.dist_eq]
      exact (he (d, n) x).trans hn
    exact mem_closure_of_tendsto ht (Eventually.of_forall fun n ↦
      ⟨u (d, n), mem_range_self _, rfl⟩)
  have hb (f : CpSpace X) (hf : f ∈ S) (h2 : ∀ x, |f.val x| ≤ 2) : f ∈ B := by
    refine ⟨⟨f, hf⟩, closure_subtype.mpr ?_, rfl⟩
    have ht := mem_closure_image continuous_clip.continuousAt (hdense f)
    rw [clip_eq f h2] at ht
    exact closure_minimal hcl isClosed_closure ht
  refine network B hB fun f hf ε hε ↦ ?_
  obtain ⟨k, hk, he'⟩ := h f (fun x ↦ (hf x).trans (by norm_num))
    (min 1 ε) (lt_min one_pos hε)
  refine ⟨k, hb k hk (fun x ↦ ?_), fun x ↦ (he' x).trans_le (min_le_right _ _)⟩
  have h1 := (he' x).trans_le (min_le_left _ _)
  have h2 := abs_add_le (k.val x - f.val x) (f.val x)
  rw [sub_add_cancel] at h2
  linarith [hf x]

/-- A countable cover of a separable pointwise space by omega-monolithic
subspaces gives a countable network for the entire space. -/
public theorem separable [SeparableSpace (CpSpace X)] (Y : ℕ → Set (CpSpace X))
    (hY : ⋃ n, Y n = univ) (hy : ∀ n, IsOmegaMonolithic (Y n)) :
    HasCountableNetwork (CpSpace X) := by
  obtain ⟨n, L, hL, h⟩ := ball Y hY
  exact separable_ball (L ⁻¹' Y n) (mono (hL.restrict (mapsTo_preimage L (Y n))) (hy n)) h

end TopologyByExample.OpenProblems.Resolved.CpMonolithic
