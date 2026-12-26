/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.GraphApproximation
public import TopologyByExample.Theorems.Banach.Absorption
public import Mathlib.Topology.MetricSpace.Polish
import TopologyByExample.Theorems.Banach.Relative
import TopologyByExample.Theorems.CompleteProperties

/-!
# Complements of complete subspaces in compact convex models

If maps into a completely metrizable copy approximate the identity,
and the complement contains the image of the open convex set generating
the model, that complement is an absorbing boundary.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Banach

/-- A completely metrizable space has σ-compact remainder in every
Hausdorff compactification. -/
theorem isSigmaCompact_compl_of_denseEmbedding {X Y : Type*} [TopologicalSpace X]
    [IsCompletelyMetrizableSpace X] [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    {f : X → Y} (hf : IsEmbedding f) (hd : DenseRange f) : IsSigmaCompact (range f)ᶜ := by
  have : CechCompleteSpace X := CechCompleteSpace.of_completelyMetrizable
  have he : IsDenseEmbedding f := { hf with dense := hd }
  obtain ⟨U, ho, h⟩ := (CechCompleteSpace.isGδ_range he).eq_iInter_nat
  rw [h, compl_iInter]
  exact isSigmaCompact_iUnion_of_isCompact _ fun n ↦ (ho n).isClosed_compl.isCompact

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- A criterion for absorption in the compact closure of a linear image. -/
theorem isAbsorbingBoundary_compl_range [CompleteSpace E] (hi : ¬ FiniteDimensional ℝ E)
    {L : E →L[ℝ] F} (hl : Function.Injective L) {U : Set E} (ho : IsOpen U) (hc : Convex ℝ U)
    {K : Set F} (hk : IsCompact K) (he : K = closure (L '' U))
    {X : Type*} [TopologicalSpace X] [IsCompletelyMetrizableSpace X]
    {g : X → K} (hg : IsEmbedding g) (hm : ∀ x : K, x.val ∈ L '' U → x ∉ range g)
    (ha : ∀ ε : ℝ, 0 < ε → ∃ f : K → K, Continuous f ∧
      (∀ x, f x ∈ range g) ∧ ∀ x, dist (f x) x < ε) :
    IsAbsorbingBoundary (range g)ᶜ := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have hd : DenseRange g := by
    intro x
    refine Metric.mem_closure_iff.mpr fun ε hε ↦ ?_
    obtain ⟨f, -, hf, hd⟩ := ha ε hε
    exact ⟨f x, hf x, (dist_comm ..).trans_lt (hd x)⟩
  apply IsAbsorbingBoundary.of_metric (isSigmaCompact_compl_of_denseEmbedding hg hd)
  · simpa only [mem_compl_iff, not_not] using ha
  intro C hC hs ε hε
  obtain ⟨f, hf, hfix, hd, hmem⟩ := exists_relative_embedding hi hl ho hc hk he hC.isClosed hε
  exact ⟨f, hf, fun x ↦ (hmem x).elim (fun hx ↦ hs hx) (hm _), hfix, hd⟩

namespace ConvexModel

variable {p : E → ℝ} {r : ℝ} {J : E →L[ℝ] F}

/-- The remainder of the graph is an absorbing boundary in the compact body. -/
theorem isAbsorbingBoundary_compl_graph [CompleteSpace E] (hi : ¬ FiniteDimensional ℝ E)
    (hj : IsCompactOperator J) (hji : Function.Injective J) (hp : Continuous p)
    (hc : ConvexOn ℝ univ p) (hn : ∀ x, ‖x‖ ≤ p x) (hr : p 0 < r)
    (he : IsEmbedding (fun x ↦ (J x, p x))) :
    IsAbsorbingBoundary (range (graph J p r))ᶜ := by
  let : IsCompletelyMetrizableSpace {x // p x < r} :=
    (isOpen_lt hp continuous_const).isCompletelyMetrizableSpace
  exact isAbsorbingBoundary_compl_range (infinite_prod_left hi ℝ) (lift_injective hji)
    (strip_open hp) (strip_convex hc) (body_compact hj hn) rfl (graph_embedding he)
    (fun _ ↦ disjoint_graph hji) (fun _ ↦ approximate_graph hi hj hp hc hn hr)

/-- The lower graph represents the whole normed space. -/
theorem graph_homeomorph (hp : Continuous p) (hc : ConvexOn ℝ univ p)
    (hn : ∀ x, ‖x‖ ≤ p x) (hr : p 0 < r) (he : IsEmbedding (fun x ↦ (J x, p x))) :
    Nonempty (E ≃ₜ range (graph J p r)) := by
  have hu : Convex ℝ {x | p x < r} := by simpa using hc.convex_lt r
  obtain ⟨e⟩ := homeomorph_bounded_open_convex (isOpen_lt hp continuous_const) hu ⟨0, hr⟩
    (isBounded_iff_forall_norm_le.mpr ⟨r, fun x hx ↦ (hn x).trans (le_of_lt hx)⟩)
  exact ⟨e.trans (graph_embedding he).toHomeomorph⟩

end ConvexModel

end TopologyByExample.Banach
