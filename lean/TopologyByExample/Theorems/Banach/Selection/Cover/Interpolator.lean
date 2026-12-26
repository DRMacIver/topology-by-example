/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Michael
import Mathlib.Analysis.Convex.PartitionOfUnity
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# Interpolation by a continuous family of convex selections

Fix a fiber and a nonempty convex subset inside it. Any compact
subset of its closure can be approximated to prescribed accuracy
by a continuous family of global selections with the correct
values at the fixed parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Metric

namespace TopologyByExample.Banach

variable {X E : Type*} [TopologicalSpace X] [ParacompactSpace X] [T2Space X]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E] {H : X → Set E}

/-- For a closed convex lower hemicontinuous field, prescribe the
value of a continuous selection at a single point. -/
theorem exists_selection_through (hu : LowerHemicontinuous H)
    (hne : ∀ x, (H x).Nonempty) (hcv : ∀ x, Convex ℝ (H x)) (hcl : ∀ x, IsClosed (H x))
    {x : X} {v : E} (hv : v ∈ H x) :
    ∃ f : X → E, Continuous f ∧ (∀ y, f y ∈ H y) ∧ f x = v := by
  have hm (a : ({x} : Set X)) : v ∈ H a.val := (mem_singleton_iff.mp a.property).symm ▸ hv
  obtain ⟨f, hf, hmem, he⟩ := exists_selection_extension hu hne hcv hcl isClosed_singleton
    continuous_const hm
  exact ⟨f, hf, hmem, he ⟨x, rfl⟩⟩

/-- Continuous interpolation on a closed subset of the closure of
a convex set in a single fiber. The interpolating map is a continuous
family of selections and can have arbitrarily small uniform error. -/
theorem exists_selection_interpolator (hu : LowerHemicontinuous H)
    (hne : ∀ x, (H x).Nonempty) (hcv : ∀ x, Convex ℝ (H x)) (hcl : ∀ x, IsClosed (H x))
    {x : X} {D K : Set E} (hd : D.Nonempty) (hdc : Convex ℝ D) (hs : D ⊆ H x)
    (hk : IsClosed K) (hks : K ⊆ closure D) {ε : ℝ} (hp : 0 < ε) :
    ∃ b : X × E → E, Continuous b ∧ (∀ y v, b (y, v) ∈ H y) ∧
      (∀ v, b (x, v) ∈ D) ∧ ∀ v ∈ K, b (x, v) ∈ ball v ε := by
  choose f hf hm he using fun i : D ↦ exists_selection_through hu hne hcv hcl (hs i.property)
  let U (i : D) := ball i.val ε ∪ Kᶜ
  have hU : univ ⊆ ⋃ i, U i := by
    intro v _
    by_cases h : v ∈ K
    · obtain ⟨i, hi, hi'⟩ := mem_closure_iff.mp (hks h) ε hp
      exact mem_iUnion.mpr ⟨⟨i, hi⟩, Or.inl hi'⟩
    · obtain ⟨i, hi⟩ := hd
      exact mem_iUnion.mpr ⟨⟨i, hi⟩, Or.inr h⟩
  obtain ⟨ρ, hρ⟩ := PartitionOfUnity.exists_isSubordinate isClosed_univ U
    (fun _ ↦ isOpen_ball.union hk.isOpen_compl) hU
  let b (p : X × E) := ∑ᶠ i, ρ i p.2 • f i p.1
  have hb : Continuous b := by
    apply continuous_finsum
    · exact fun i ↦ ((ρ i).continuous.comp continuous_snd).smul ((hf i).comp continuous_fst)
    · exact (ρ.locallyFinite.preimage_continuous continuous_snd).subset
        fun i p h ↦ show ρ i p.2 ≠ 0 from fun e ↦ h (by simp [e])
  refine ⟨b, hb, fun y v ↦ (hcv y).finsum_mem (fun i ↦ ρ.nonneg i v)
    (ρ.sum_eq_one (mem_univ v)) (fun i _ ↦ hm i y), fun v ↦ ?_, fun v hv ↦ ?_⟩
  · exact hdc.finsum_mem (fun i ↦ ρ.nonneg i v) (ρ.sum_eq_one (mem_univ v))
      (fun i _ ↦ (he i).symm ▸ i.property)
  · refine (convex_ball v ε).finsum_mem (fun i ↦ ρ.nonneg i v)
      (ρ.sum_eq_one (mem_univ v)) (fun i hi ↦ ?_)
    rw [he i, mem_ball, dist_comm]
    exact (hρ i (subset_tsupport _ hi)).resolve_right (not_not.mpr hv)

end TopologyByExample.Banach
