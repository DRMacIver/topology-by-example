/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.Banach.Shrinking.Bound
public import Mathlib.Analysis.Convex.PartitionOfUnity
import Mathlib.Tactic.Linarith

/-!
# Separating barycentres of disjointly supported partitions

For labels with independent new directions, a single continuous
real-valued parameter controls the separation between images of
points with disjoint supports. Local finiteness suffices. There is
no bound on the multiplicity of the cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.Banach

variable {X M ι : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]

private theorem disjoint_sum_bound {c : ι → ℝ} {v : ι → X}
    (h : ∀ (s : Finset ι) (a : ι → ℝ),
      ∑ i ∈ s, |a i| ≤ (∏ i ∈ s, c i) * ‖∑ i ∈ s, a i • v i‖)
    {s t : Finset ι} (hd : Disjoint s t) {a b : ι → ℝ}
    (ha : ∀ i, 0 ≤ a i) (hb : ∀ i, 0 ≤ b i)
    (hs : ∑ i ∈ s, a i = 1) (ht : ∑ i ∈ t, b i = 1) :
    2 ≤ (∏ i ∈ s, c i) * (∏ i ∈ t, c i) *
      dist (∑ i ∈ s, a i • v i) (∑ i ∈ t, b i • v i) := by
  classical
  let f (i : ι) := if i ∈ s then a i else -b i
  have hf (i) (hi : i ∈ s) : f i = a i := ite_eq_left hi
  have hg (i) (hi : i ∈ t) : f i = -b i := ite_eq_right (Finset.disjoint_right.mp hd hi)
  have h₁ : ∑ i ∈ s ∪ t, |f i| = 2 := by
    rw [Finset.sum_union hd,
      Finset.sum_congr rfl (fun i (hi : i ∈ s) ↦ (congrArg abs (hf i hi)).trans
        (abs_of_nonneg (ha i))),
      Finset.sum_congr rfl (fun i (hi : i ∈ t) ↦ (congrArg abs (hg i hi)).trans
        ((abs_neg _).trans (abs_of_nonneg (hb i)))), hs, ht]
    norm_num
  have h₂ : ∑ i ∈ s ∪ t, f i • v i = (∑ i ∈ s, a i • v i) - ∑ i ∈ t, b i • v i := by
    rw [Finset.sum_union hd, sub_eq_add_neg, ← Finset.sum_neg_distrib]
    exact congrArg₂ (· + ·) (Finset.sum_congr rfl fun i hi ↦ by rw [hf i hi])
      (Finset.sum_congr rfl fun i hi ↦ by rw [hg i hi, neg_smul])
  rw [dist_eq_norm, ← h₁, ← h₂, ← Finset.prod_union hd]
  exact h _ _

variable [TopologicalSpace M] [ParacompactSpace M] [T2Space M]

/-- A continuous majorant of the product of any fixed factors
at least one over the finite support of a partition of unity. -/
theorem exists_support_product_majorant (ρ : PartitionOfUnity ι M univ)
    {c : ι → ℝ} (hc : ∀ i, 1 ≤ c i) :
    ∃ L : M → ℝ, Continuous L ∧ ∀ x, ∏ i ∈ ρ.finsupport x, c i ≤ L x := by
  obtain ⟨L, hL⟩ := exists_continuous_forall_mem_convex_of_local_const
    (t := fun x ↦ Ici (∏ i ∈ ρ.finsupport x, c i)) (fun _ ↦ convex_Ici _) (fun x ↦ by
      refine ⟨∏ i ∈ ρ.fintsupport x, c i, ?_⟩
      filter_upwards [ρ.eventually_fintsupport_subset x] with y hy
      exact Finset.prod_le_prod_of_subset_of_one_le₀
        ((ρ.finsupport_subset_fintsupport y).trans hy) (fun i _ ↦ zero_le_one.trans (hc i))
        (fun i _ _ ↦ hc i))
  exact ⟨L, L.continuous, hL⟩

/-- The separation estimate used to detect nearby inverse images. -/
theorem exists_disjoint_support_bound [LinearOrder ι] (ρ : PartitionOfUnity ι M univ)
    {v : ι → X}
    (hv : ∀ i, v i ∉ (Submodule.span ℝ (range fun j : Iio i ↦ v j.val)).topologicalClosure) :
    ∃ L : M → ℝ, Continuous L ∧ ∀ x y, Disjoint (ρ.finsupport x) (ρ.finsupport y) →
      2 ≤ L x * L y * dist (∑ᶠ i, ρ i x • v i) (∑ᶠ i, ρ i y • v i) := by
  obtain ⟨c, hc, h⟩ := exists_product_bound hv
  obtain ⟨L, hL, hle⟩ := exists_support_product_majorant ρ hc
  have hn (x : M) : 0 ≤ ∏ i ∈ ρ.finsupport x, c i :=
    Finset.prod_nonneg fun i _ ↦ zero_le_one.trans (hc i)
  refine ⟨L, hL, fun x y hd ↦ ?_⟩
  rw [← ρ.sum_finsupport_smul_eq_finsum (fun i _ ↦ v i),
    ← ρ.sum_finsupport_smul_eq_finsum (fun i _ ↦ v i)]
  exact (disjoint_sum_bound h hd (fun i ↦ ρ.nonneg i x) (fun i ↦ ρ.nonneg i y)
    (ρ.sum_finsupport (mem_univ x)) (ρ.sum_finsupport (mem_univ y))).trans
      (mul_le_mul_of_nonneg_right (mul_le_mul (hle x) (hle y) (hn y)
        ((hn x).trans (hle x))) dist_nonneg)

end TopologyByExample.Banach
