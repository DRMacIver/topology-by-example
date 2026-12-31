/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoSequential
public import TopologyByExample.Theorems.AlphaTwoRamsey

/-!
# Ramsey selection on sequentially open copies

Thin the indices together so that both the row limits and all
above-diagonal entries belong to the copy containing the limit.
Apply Ramsey selection to the reindexed array in that copy.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The iterated-limit property is local for sequentially open covers. -/
theorem SequentialCopies.ramsey (h : SequentialCopies X Y) (hy : Ramsey Y) : Ramsey X := by
  classical
  intro x s y hs hyl
  obtain ⟨f, hf, ⟨z, rfl⟩, hv⟩ := h x
  have : Nonempty Y := ⟨z⟩
  let r := invFun f
  have hr {w} (hw : w ∈ range f) : f (r w) = w := invFun_eq hw
  obtain ⟨a, ha⟩ := eventually_atTop.mp (hv _ _ hyl)
  have he (i) : ∀ᶠ j in atTop, ∀ t ∈ Icc a i, s t j ∈ range f := by
    refine (eventually_all_finite (finite_Icc _ _)).mpr fun t ht ↦ ?_
    exact hv (r (y t)) (s t) (by rw [hr (ha t ht.1)]; exact hs t)
  choose b hb using fun i ↦ ((eventually_gt_atTop i).and (he i)).exists
  let u (i : ℕ) := b^[i] a
  have hu (i) : u (i + 1) = b (u i) := iterate_succ_apply' _ _ _
  have hm : StrictMono u := strictMono_nat_of_lt_succ fun i ↦ by rw [hu]; exact (hb _).1
  have hm' (i) : a ≤ u i := hm.monotone (Nat.zero_le i)
  have ht (i j) (hij : i < j) : s (u i) (u j) ∈ range f := by
    cases j with
    | zero => exact (Nat.not_lt_zero _ hij).elim
    | succ j =>
      rw [hu]
      exact (hb _).2 _ ⟨hm' _, hm.monotone (Nat.le_of_lt_succ hij)⟩
  let v i := r (y (u i))
  let t i j := r (s (u i) (u j))
  have h₁ : Tendsto v atTop (𝓝 z) := by
    apply hf.tendsto_nhds_iff.mpr
    exact (hyl.comp hm.tendsto_atTop).congr fun i ↦ (hr (ha _ (hm' i))).symm
  have h₂ (i) : Tendsto (t i) atTop (𝓝 (v i)) := by
    apply hf.tendsto_nhds_iff.mpr
    rw [show f (v i) = y (u i) from hr (ha _ (hm' i))]
    exact ((hs _).comp hm.tendsto_atTop).congr'
      ((eventually_gt_atTop i).mono fun j hij ↦ (hr (ht i j hij)).symm)
  obtain ⟨M, hi, hc⟩ := hy _ _ _ h₂ h₁
  refine ⟨u '' M, hi.image hm.injective.injOn, fun V hV ↦ ?_⟩
  obtain ⟨k, hk⟩ := hc _ (hf.continuous.continuousAt.preimage_mem_nhds hV)
  refine ⟨u k, ?_⟩
  rintro _ ⟨i, hi, rfl⟩ _ ⟨j, hj, rfl⟩ hki hij
  have hij' := hm.lt_iff_lt.mp hij
  have hh : f (r (s (u i) (u j))) ∈ V := hk i hi j hj (hm.lt_iff_lt.mp hki) hij'
  rwa [hr (ht i j hij')] at hh

/-- Ramsey selection agrees on a nonempty space and the covering copies. -/
theorem SequentialCopies.ramsey_iff [Nonempty X] (h : SequentialCopies X Y) :
    Ramsey X ↔ Ramsey Y := by
  obtain ⟨f, hf, -⟩ := h (Classical.arbitrary X)
  exact ⟨fun hX ↦ hX.inducing hf.isInducing, h.ramsey⟩

end TopologyByExample.Alpha
