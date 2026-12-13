/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Fintype.Order
public import TopologyByExample.Operators.Product
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.OpenProblems.Solutions.TbeOp0311.Selection

/-!
# The finite-support parameter space

In a product of countable metrizable spaces, the points with finite support
form a σ-compact zero-dimensional Fréchet–Urysohn space. Compact sets bounding
both support size and the codes of all non-default entries exhaust this space.
The sequence construction extends the finite support recursion used in
`Spaces.SigmaProductCantorCube` to nondiscrete coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Topology TopologicalSpace Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0311

variable {ι : Type} {D : ι → Type} (e : ∀ i, D i)

/-- Parameters that differ from the chosen base point in only finitely many places. -/
abbrev Param := {x : ∀ i, D i // {i | x i ≠ e i}.Finite}

variable [∀ i, MetricSpace (D i)]

scoped instance paramFrechet : FrechetUrysohnSpace (Param e) := by
  classical
  refine ⟨fun A x hx => ?_⟩
  let r (n : ℕ) := (1 / 2 : ℝ) ^ n
  have approx (n) (F : Finset ι) : ∃ a ∈ A, ∀ i ∈ F, dist (a.val i) (x.val i) < r n := by
    let U (i : ι) := (fun a : Param e => a.val i) ⁻¹' Metric.ball (x.val i) (r n)
    have ho : IsOpen (⋂ i ∈ F, U i) := isOpen_biInter_finset fun i _ =>
      Metric.isOpen_ball.preimage ((continuous_apply i).comp continuous_subtypeVal)
    have hr : 0 < r n := by unfold r; positivity
    obtain ⟨a, h, ha⟩ := mem_closure_iff.mp hx _ ho
      (mem_iInter₂.mpr fun i _ => Metric.mem_ball_self hr)
    exact ⟨a, ha, fun i hi => mem_iInter₂.mp h i hi⟩
  choose a ha hdist using approx
  let F : ℕ → Finset ι := Nat.rec (motive := fun _ => Finset ι) x.property.toFinset
    (fun n s => s ∪ (a n s).property.toFinset)
  have hs (n : ℕ) : F (n+1) = F n ∪ (a n (F n)).property.toFinset := rfl
  have hm : Monotone F := monotone_nat_of_le_succ fun n => by
    rw [hs]
    exact Finset.subset_union_left
  refine ⟨fun n => a n (F n), fun n => ha _ _, ?_⟩
  rw [tendsto_subtype_rng, tendsto_pi_nhds]
  intro i
  rcases Classical.em (∃ n : ℕ, i ∈ F n) with hi | hi
  · obtain ⟨m, hm'⟩ := hi
    refine Metric.tendsto_nhds.mpr fun ε hε => ?_
    have ht : Tendsto r atTop (𝓝 0) :=
      tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
    filter_upwards [eventually_ge_atTop m, ht.eventually (gt_mem_nhds hε)] with n h h'
    exact (hdist n _ i (hm h hm')).trans h'
  · push Not at hi
    refine tendsto_nhds_of_eventually_eq (Eventually.of_forall fun n => ?_)
    have h₁ : x.val i = e i := by
      have h : i ∉ x.property.toFinset := hi 0
      simpa using h
    have h₂ := hi (n + 1)
    rw [hs, Finset.mem_union, not_or] at h₂
    rw [h₁]
    simpa using h₂.2

variable [∀ i, Countable (D i)]

scoped instance paramZeroDimensional : ZeroDimensionalSpace (Param e) :=
  zeroDimensionalSpace_of_isInducing (Y := ∀ i, D i) (f := Subtype.val)
    IsEmbedding.subtypeVal.isInducing

scoped instance paramSigmaCompact : SigmaCompactSpace (Param e) := by
  classical
  let (i : ι) : Encodable (D i) := Encodable.ofCountable _
  let C (n : ℕ) (i : ι) : Set (D i) := insert (e i) (Encodable.encode ⁻¹' Iic n)
  have ck (n i) : IsCompact (C n i) :=
    ((finite_Iic n).preimage Encodable.encode_injective.injOn |>.insert (e i)).isCompact
  let S (n : ℕ) : Set (∀ i, D i) :=
    {x | ∀ F : Finset ι, (∀ i ∈ F, x i ≠ e i) → F.card ≤ n}
  have cl (n) : IsClosed (S n) := by
    apply isClosed_of_closure_subset
    intro x hx F hF
    have ho : IsOpen (⋂ i ∈ F, {y : ∀ i, D i | y i ≠ e i}) :=
      isOpen_biInter_finset fun i _ => isClosed_eq (continuous_apply i) continuous_const
        |>.isOpen_compl
    obtain ⟨y, hy, hyS⟩ := mem_closure_iff.mp hx _ ho (mem_iInter₂.mpr hF)
    exact hyS F (mem_iInter₂.mp hy)
  let K (n) := {x : ∀ i, D i | ∀ i, x i ∈ C n i} ∩ S n
  have hk (n) : IsCompact (K n) := (isCompact_pi_infinite (ck n)).inter_right (cl n)
  let v : Param e → (∀ i, D i) := Subtype.val
  refine ⟨fun n => v ⁻¹' K n, fun n => ?_, eq_univ_of_forall fun x => ?_⟩
  · apply (IsEmbedding.subtypeVal
      (p := fun x : ∀ i, D i => {i | x i ≠ e i}.Finite)).isCompact_iff.mpr
    change IsCompact (v '' (v ⁻¹' K n))
    rw [image_preimage_eq_of_subset]
    · exact hk n
    intro x hx
    refine ⟨⟨x, ?_⟩, rfl⟩
    by_contra h
    obtain ⟨F, hF, hcard⟩ := Set.Infinite.exists_subset_card_eq h (n+1)
    have hle := hx.2 F fun i hi => hF hi
    rw [hcard] at hle
    exact Nat.not_succ_le_self n hle
  · let u (i : ι) := Encodable.encode (x.val i)
    obtain ⟨m, hm⟩ := Set.Finite.exists_le (Set.Finite.image u x.property)
    refine mem_iUnion.mpr ⟨max m x.property.toFinset.card, ?_, ?_⟩
    · intro i
      by_cases hi : x.val i = e i
      · exact Or.inl hi
      exact Or.inr ((hm _ ⟨i, hi, rfl⟩).trans (le_max_left _ _))
    · intro F hF
      refine le_trans (Finset.card_le_card ?_) (le_max_right _ _)
      exact fun i hi => x.property.mem_toFinset.mpr (hF i hi)

end TopologyByExample.OpenProblems.Solutions.TbeOp0311
