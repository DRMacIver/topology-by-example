/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.WeakGeneration
public import Mathlib.Analysis.Convex.Basic
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# An apex outside a σ-compact obstacle

A closed convex set which is not σ-compact has points arbitrarily
near any given point outside the linear span of a prescribed
σ-compact set. The resulting straight cones can avoid obstacles.
Closed infinite-dimensional subspaces satisfy the required hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Filter Topology

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A σ-compact Banach space is finite dimensional. -/
theorem finiteDimensional_of_isSigmaCompact_univ [CompleteSpace E]
    (h : IsSigmaCompact (univ : Set E)) : FiniteDimensional ℝ E := by
  obtain ⟨K, hk, he⟩ := h
  obtain ⟨n, x, hx⟩ := nonempty_interior_of_iUnion_of_closed (fun n ↦ (hk n).isClosed) he
  obtain ⟨r, hr, hs⟩ := nhds_basis_closedBall.mem_iff.mp (mem_interior_iff_mem_nhds.mp hx)
  exact FiniteDimensional.of_isCompact_closedBall ℝ hr
    ((hk n).of_isClosed_subset isClosed_closedBall hs)

/-- A closed infinite-dimensional subspace of a Banach space
cannot be σ-compact. -/
theorem not_isSigmaCompact_submodule [CompleteSpace E] {V : Submodule ℝ E}
    (hcl : IsClosed (V : Set E)) (hi : ¬ FiniteDimensional ℝ V) :
    ¬ IsSigmaCompact (V : Set E) := by
  have : CompleteSpace V := hcl.completeSpace_coe
  intro hs
  refine hi (finiteDimensional_of_isSigmaCompact_univ ?_)
  rw [Subtype.isSigmaCompact_iff, image_univ, Subtype.range_coe]
  exact hs

/-- Every point strictly past the initial point of a segment
from a subspace toward an exterior point is exterior. -/
theorem combo_notMem_submodule {V : Submodule ℝ E} {u v : E}
    (hu : u ∈ V) (hv : v ∉ V) (s : ℝ) {t : ℝ} (ht : t ≠ 0) :
    s • u + t • v ∉ V := by
  intro h
  have htv := V.sub_mem h (V.smul_mem s hu)
  rw [add_sub_cancel_left] at htv
  exact hv ((V.smul_mem_iff ht).mp htv)

/-- Union of two σ-compact sets. -/
theorem isSigmaCompact_union {α : Type*} [TopologicalSpace α] {A B : Set α}
    (ha : IsSigmaCompact A) (hb : IsSigmaCompact B) : IsSigmaCompact (A ∪ B) := by
  obtain ⟨a, ha, rfl⟩ := ha
  obtain ⟨b, hb, rfl⟩ := hb
  exact ⟨fun n ↦ a n ∪ b n, fun n ↦ (ha n).union (hb n), iUnion_union_distrib a b⟩

/-- Choose a point near a specified point in a closed convex set
outside the span of a prescribed σ-compact set. -/
theorem exists_near_outside_span {H A : Set E} (hcl : IsClosed H) (hc : Convex ℝ H)
    (hH : ¬ IsSigmaCompact H) (ha : IsSigmaCompact A) {u : E} (hu : u ∈ H)
    {ε : ℝ} (hp : 0 < ε) :
    ∃ v ∈ H, v ∈ ball u ε ∧ v ∉ Submodule.span ℝ A := by
  let V := Submodule.span ℝ (insert u A)
  have hv : IsSigmaCompact (V : Set E) := by
    apply isSigmaCompact_span
    rw [← singleton_union]
    exact isSigmaCompact_union isCompact_singleton.isSigmaCompact ha
  obtain ⟨w, hw, hw'⟩ := not_subset.mp (show ¬ H ⊆ (V : Set E) from
    fun h ↦ hH (hv.of_isClosed_subset hcl h))
  let g (t : ℝ) := (1 - t) • u + t • w
  have hg : Continuous g := by unfold g; fun_prop
  have hnear : ∀ᶠ t in 𝓝[>] (0 : ℝ), g t ∈ ball u ε :=
    (hg.continuousWithinAt.eventually (isOpen_ball.eventually_mem (by simpa [g] using
      (mem_ball_self (x := u) hp))))
  have ht' : ∀ᶠ t in 𝓝[>] (0 : ℝ), t < 1 :=
    mem_nhdsWithin_of_mem_nhds (gt_mem_nhds zero_lt_one)
  have ht : ∀ᶠ t in 𝓝[>] (0 : ℝ), 0 < t := self_mem_nhdsWithin
  obtain ⟨t, ht, ht', hn⟩ := (ht.and (ht'.and hnear)).exists
  refine ⟨g t, hc hu hw (sub_nonneg.mpr (le_of_lt ht')) (le_of_lt ht) (by ring), hn, ?_⟩
  have hu' : u ∈ V := Submodule.subset_span (mem_insert _ _)
  exact fun h ↦ combo_notMem_submodule hu' hw' (1 - t) (ne_of_gt ht)
    (Submodule.span_mono (subset_insert u A) h)

end TopologyByExample.Banach
