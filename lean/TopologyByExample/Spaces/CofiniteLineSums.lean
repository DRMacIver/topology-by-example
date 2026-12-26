/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CofinitePointDouble
public import TopologyByExample.Operators.CofinitePointPaths
public import Mathlib.Topology.Instances.Real.Lemmas
import TopologyByExample.Theorems.SparseTwin014

/-!
# Sums of lines with two cofinite points

Each new point joins the open lines by injective paths. Removing both
points leaves the lines in separate path components.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Cardinal

namespace TopologyByExample.CofiniteLineSums

open CofinitePoint

/-- Two cofinite points over one copy of the real line for each index. -/
abbrev Space (D : Type*) := CofinitePoint (CofinitePoint (D × ℝ))

variable {D : Type*} [TopologicalSpace D]

private theorem large_open (U : Set (D × ℝ)) (hu : IsOpen U) (hn : U.Nonempty) :
    ¬U.Countable := by
  obtain ⟨⟨d, x⟩, hx⟩ := hn
  obtain ⟨r, hr, hs⟩ := Metric.isOpen_iff.mp
    (hu.preimage (isEmbedding_prodMkRight d).continuous) x hx
  intro hc
  have hb := (hc.preimage (isEmbedding_prodMkRight d).injective).mono hs
  rw [Real.ball_eq_Ioo, ← le_aleph0_iff_set_countable, mk_Ioo_real (by linarith)] at hb
  exact aleph0_lt_continuum.not_ge hb

/-- No ordinary point is isolated in the sum. -/
theorem no_isolated : ¬HasIsolatedPoint (D × ℝ) := by
  rintro ⟨x, hx⟩
  exact large_open _ hx (singleton_nonempty _) (countable_singleton x)

variable [DiscreteTopology D]

/-- The lines are open charts. -/
theorem chart (d : D) : IsOpenEmbedding (Prod.mk d : ℝ → D × ℝ) := by
  refine ⟨isEmbedding_prodMkRight _, ?_⟩
  have he : range (Prod.mk d : ℝ → D × ℝ) = Prod.fst ⁻¹' {d} := by
    ext ⟨e, t⟩
    constructor
    · rintro ⟨x, h⟩
      exact (congrArg Prod.fst h).symm
    intro h
    exact ⟨t, Prod.ext (show e = d from h).symm rfl⟩
  rw [he]
  exact (isOpen_discrete _).preimage continuous_fst

private theorem locally_lines : LocallyInjectivelyPathConnectedSpace (D × ℝ) := by
  have : LocallyInjectivelyPathConnectedSpace ℝ :=
    locallyInjectivelyPathConnectedSpace_of_normedSpace
  constructor
  rintro ⟨d, x⟩ U hu hx
  obtain ⟨V, hv, hy, hs, hi⟩ := LocallyInjectivelyPathConnectedSpace.exists_open x _
    (hu.preimage (chart d).continuous) hx
  exact ⟨_, (chart d).isOpenMap V hv, mem_image_of_mem _ hy, image_subset_iff.mpr hs,
    (Homeomorph.injectivelyPathConnectedSpace_iff
      ((chart d).isEmbedding.homeomorphImage V)).mp hi⟩

/-- The patch containing just one of the new points is injectively path connected. -/
theorem single : InjectivelyPathConnectedSpace (CofinitePoint (D × ℝ)) := by
  have := locally_lines (D := D)
  exact injectively_of_locally no_isolated

/-- Open injectively path connected neighbourhoods form a basis at every point. -/
theorem locally : LocallyInjectivelyPathConnectedSpace (Space D) := by
  have := locally_lines (D := D)
  have := locally_of_locally (no_isolated (D := D))
  exact Double.locally_of_single

variable [Infinite D]

/-- A path in the sum projects to a single index. -/
theorem infinitely_many_components : Infinite (ZerothHomotopy (D × ℝ)) := by
  apply Infinite.of_injective fun d : D ↦ ZerothHomotopy.mk (d, (0 : ℝ))
  intro a b h
  have hj : Joined (a, (0 : ℝ)) (b, 0) := Quotient.exact h
  obtain ⟨p⟩ := hj.map continuous_fst
  exact (isPreconnected_range p.continuous).subsingleton
    ⟨0, p.source⟩ ⟨1, p.target⟩

/-- Every pair of distinct points can be joined by an injective path. -/
theorem injectively : InjectivelyPathConnectedSpace (Space D) := by
  have := single (D := D)
  exact injectively_of_injectively

/-- The two added points are distinct and joined. -/
theorem not_totallyPathDisconnected : ¬TotallyPathDisconnectedSpace (Space D) := by
  intro h
  have := injectively (D := D)
  have e := h.eq_of_joined point (base point) (PathPreconnectedSpace.joined _ _)
  cases e

omit [DiscreteTopology D] in
/-- Every nonempty open set contains an ordinary interval, so is uncountable. -/
theorem large (U : Set (Space D)) (hu : IsOpen U) (hn : U.Nonempty) :
    ¬U.Countable := by
  have : Infinite (CofinitePoint (D × ℝ)) := Infinite.of_injective base base_injective
  intro hc
  exact large_open _ hu.1.1 (trace_nonempty hu.1 (trace_nonempty hu hn))
    ((hc.preimage base_injective).preimage base_injective)

end TopologyByExample.CofiniteLineSums
