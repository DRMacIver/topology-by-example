/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.LocalAtoms
import Mathlib.Topology.Algebra.InfiniteSum.Real

/-!
# Pasting atomic representations

On a directed open cover, local representations of the same functional
agree on overlaps. The local norm estimate controls every finite sum of
absolute weights in the union. An approximation by cutoffs proves that
the resulting summable family represents the functional throughout the
union. One more isolated point of the complement can always be added.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.BanachCK

variable {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
  {L : C(K, ℝ) →L[ℝ] ℝ} {C : Set (Set K)} {w : lp (fun _ : K ↦ ℝ) 1}

/-- A representation valid on each member of a directed open family
is valid on its union. -/
theorem RepresentsOn.sUnion (hc : C.Nonempty) (ho : ∀ U ∈ C, IsOpen U)
    (hd : DirectedOn (· ⊆ ·) C) (h : ∀ U ∈ C, RepresentsOn L U w) :
    RepresentsOn L (⋃₀ C) w := by
  intro f hf
  have hclosed := isClosed_eq L.continuous (atomicEmbedding K w).continuous
  change f ∈ {g | L g = atomicEmbedding K w g}
  rw [← hclosed.closure_eq]
  refine Metric.mem_closure_iff.mpr fun ε he ↦ ?_
  let F := {x : K | ε / 2 ≤ |f x|}
  have hF : IsCompact F := (isClosed_le continuous_const f.continuous.abs).isCompact
  have hs : F ⊆ ⋃₀ C := by
    intro x hx
    by_contra hn
    change ε / 2 ≤ |f x| at hx
    rw [hf x hn, abs_zero] at hx
    exact (half_pos he).not_ge hx
  obtain ⟨U, hu, hfu⟩ := hF.elim_directedOn_cover C ho hs hd hc
  obtain ⟨g, hzero, hone, hb⟩ := exists_cutoff (ho U hu) hF hfu
  refine ⟨f * g, h U hu _ (fun x hx ↦ by rw [ContinuousMap.mul_apply, hzero x hx, mul_zero]), ?_⟩
  rw [dist_eq_norm]
  refine lt_of_le_of_lt ((ContinuousMap.norm_le _ (half_pos he).le).mpr ?_) (half_lt_self he)
  intro x
  rw [ContinuousMap.sub_apply, ContinuousMap.mul_apply, Real.norm_eq_abs]
  by_cases hx : x ∈ F
  · rw [hone x hx, mul_one, sub_self, abs_zero]
    exact (half_pos he).le
  rw [← mul_one_sub, abs_mul, abs_of_nonneg (sub_nonneg.mpr (hb x).2)]
  exact (mul_le_of_le_one_right (abs_nonneg _) (sub_le_self _ (hb x).1)).trans (not_le.mp hx).le

/-- Local representatives of the same functional on a directed open cover
can be assembled into one on the entire union. -/
theorem exists_representsOn_sUnion (hc : C.Nonempty) (ho : ∀ U ∈ C, IsOpen U)
    (hd : DirectedOn (· ⊆ ·) C) (h : ∀ U ∈ C, ∃ v, RepresentsOn L U v) :
    ∃ w, RepresentsOn L (⋃₀ C) w := by
  classical
  choose! v hv using h
  let g (x : K) : ℝ := if hx : x ∈ ⋃₀ C then v (mem_sUnion.mp hx).choose x else 0
  have hval {U : Set K} (hu : U ∈ C) {x : K} (hx : x ∈ U) : g x = v U x := by
    have hx' : x ∈ ⋃₀ C := mem_sUnion.mpr ⟨U, hu, hx⟩
    rw [show g x = v (mem_sUnion.mp hx').choose x from dite_eq_left hx']
    obtain ⟨hw, hxw⟩ := (mem_sUnion.mp hx').choose_spec
    exact ((hv _ hw).mono inter_subset_left).eq ((hv U hu).mono inter_subset_right)
      ((ho _ hw).inter (ho U hu)) ⟨hxw, hx⟩
  have hg : Summable fun x ↦ |g x| := by
    refine summable_of_sum_le (fun _ ↦ abs_nonneg _) (c := ‖L‖) fun s ↦ ?_
    have hf : IsCompact ((s : Set K) ∩ ⋃₀ C) :=
      (s.finite_toSet.subset inter_subset_left).isCompact
    obtain ⟨U, hu, hsu⟩ := hf.elim_directedOn_cover C ho inter_subset_right hd hc
    have he (x : K) (hx : x ∈ s) : |g x| = U.indicator (fun y ↦ |v U y|) x := by
      by_cases hxu : x ∈ U
      · rw [indicator_of_mem hxu, hval hu hxu]
      have hn : x ∉ ⋃₀ C := fun h ↦ hxu (hsu ⟨hx, h⟩)
      rw [indicator_of_notMem hxu, show g x = 0 from dite_eq_right hn, abs_zero]
    rw [Finset.sum_congr rfl he]
    have ht := (hv U hu).tsum_abs_le (ho U hu)
    rw [tsum_subtype U (fun x ↦ |v U x|)] at ht
    exact (((summable_abs_l1 (v U)).indicator U).sum_le_tsum s
      (fun _ _ ↦ by rw [indicator_apply]; split <;> simp)).trans ht
  have hm : Memℓp g 1 := by
    rw [memℓp_gen_iff (by simp)]
    simpa [Real.norm_eq_abs] using hg
  let w : lp (fun _ : K ↦ ℝ) 1 := ⟨g, hm⟩
  refine ⟨w, RepresentsOn.sUnion hc ho hd fun U hu f hf ↦ ?_⟩
  rw [hv U hu f hf, atomicEmbedding_apply, atomicEmbedding_apply]
  refine tsum_congr fun x ↦ ?_
  by_cases hx : x ∈ U
  · exact congrArg (· * f x) (hval hu hx).symm
  rw [hf x hx, mul_zero, mul_zero]

/-- A local representation extends across an isolated point of the
complement by adding one point mass. -/
theorem RepresentsOn.exists_insert {U : Set K} (h : RepresentsOn L U w)
    {x : K} (ho : IsOpen (insert x U)) : ∃ v, RepresentsOn L (insert x U) v := by
  classical
  obtain ⟨g, h₀, h₁, -⟩ := exists_cutoff ho isCompact_singleton
    (show {x} ⊆ insert x U from singleton_subset_iff.mpr (mem_insert x U))
  let c := L g - atomicEmbedding K w g
  let d : lp (fun _ : K ↦ ℝ) 1 := lp.single 1 x c
  refine ⟨w + d, fun f hf ↦ ?_⟩
  have hcut : ∀ y ∉ U, (f - f x • g) y = 0 := by
    intro y hy
    rw [ContinuousMap.sub_apply, ContinuousMap.smul_apply, smul_eq_mul]
    by_cases he : y = x
    · subst y
      rw [h₁ x rfl, mul_one, sub_self]
    have h' : y ∉ insert x U := fun h' ↦ h'.elim he hy
    rw [h₀ y h', hf y h', mul_zero, sub_self]
  have he := h _ hcut
  rw [map_sub, map_smul, map_sub, map_smul, smul_eq_mul, smul_eq_mul] at he
  have hd : atomicEmbedding K d f = c * f x := by
    rw [atomicEmbedding_apply, tsum_eq_single x]
    · exact congrArg (· * f x) (lp.single_apply_self (E := fun _ : K ↦ ℝ) 1 x c)
    exact fun y hy ↦ mul_eq_zero_of_left (lp.single_apply_ne (E := fun _ : K ↦ ℝ) 1 x c hy) _
  rw [map_add, add_apply, hd, mul_comm]
  unfold c
  rw [mul_sub]
  linarith

end TopologyByExample.BanachCK
