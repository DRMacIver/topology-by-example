/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Lifts
public import Mathlib.Topology.Bases
import Mathlib.Tactic.FunProp

/-!
# Neighbourhoods and countable sets of fibres

At an ordinary point only the base coordinates matter. At a resolved
site one more coordinate suffices. In particular, subspaces meeting
countably many resolved fibres are second countable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

variable {E : Set ℝ}

/-- The coordinate needing separate control at a resolved site. -/
def viewAt (x : E) (p : Space E) : Box × ℝ := (base p, z x p)

/-- Over a site, convergence is tested by the base and this one value. -/
theorem Over.nhds {p : Space E} {x : E} (h : Over p x) :
    𝓝 p = comap (viewAt x) (𝓝 (viewAt x p)) := by
  have hc : Continuous (viewAt x) := continuous_base.prodMk (continuous_z x)
  refine le_antisymm (hc.tendsto p).le_comap ?_
  have ht : Tendsto (viewAt x) (comap (viewAt x) (𝓝 (viewAt x p))) (𝓝 (viewAt x p)) :=
    tendsto_comap
  apply tendsto_id'.mp
  refine tendsto_of_coordinates ht.fst_nhds ?_
  intro y hy
  obtain rfl := h.unique hy
  exact ht.snd_nhds

/-- At any other point the projection tests convergence. -/
theorem ordinary_nhds {p : Space E} (h : ∀ x, ¬Over p x) :
    𝓝 p = comap base (𝓝 (base p)) := by
  refine le_antisymm (continuous_base.tendsto p).le_comap ?_
  apply tendsto_id'.mp
  exact tendsto_of_coordinates (f := id) tendsto_comap (fun x hx ↦ (h x hx).elim)

/-- Small boxes in the three base coordinates suffice at an ordinary point. -/
theorem ordinary_box {p : Space E} (h : ∀ x, ¬Over p x)
    {U : Set (Space E)} (hu : U ∈ 𝓝 p) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ q : Space E, |t q - t p| < ε →
      |u q - u p| < ε → |v q - v p| < ε → q ∈ U := by
  rw [ordinary_nhds h] at hu
  obtain ⟨W, hw, hs⟩ := mem_comap.mp hu
  obtain ⟨ε, he, hb⟩ := Metric.mem_nhds_iff.mp hw
  refine ⟨ε, he, fun q ht hu hv ↦ hs (show base q ∈ W from hb ?_)⟩
  simp only [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, max_lt_iff]
  exact ⟨ht, hu, hv⟩

/-- At a site small height also bounds the signed displacement.
Only one fibre coordinate has to be restricted. -/
theorem Over.box {p : Space E} {x : E} (h : Over p x)
    {U : Set (Space E)} (hu : U ∈ 𝓝 p) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ q : Space E, |t q - x| < ε →
      v q < ε → |z x q - z x p| < ε → q ∈ U := by
  rw [h.nhds] at hu
  obtain ⟨W, hw, hs⟩ := mem_comap.mp hu
  obtain ⟨ε, he, hb⟩ := Metric.mem_nhds_iff.mp hw
  refine ⟨ε, he, fun q ht hv hz ↦ hs (show viewAt x q ∈ W from hb ?_)⟩
  simp only [Metric.mem_ball, viewAt, Prod.dist_eq, Real.dist_eq, max_lt_iff]
  change (|t q - t p| < ε ∧ |u q - u p| < ε ∧ |v q - v p| < ε) ∧ _
  rw [h.1, h.2, h.u_zero, sub_zero, sub_zero, abs_of_nonneg (nonneg_v q)]
  exact ⟨⟨ht, (abs_u q).trans_lt hv, hv⟩, hz⟩

/-- Every neighbourhood filter is countably generated. -/
instance : FirstCountableTopology (Space E) where
  nhds_generated_countable p := by
    by_cases h : ∃ x, Over p x
    · obtain ⟨x, hx⟩ := h
      rw [hx.nhds]
      infer_instance
    · rw [ordinary_nhds (not_exists.mp h)]
      infer_instance

/-- If K meets only the fibres in S, K embeds using only the
coordinates belonging to S. -/
theorem restricted_embedding {K : Set (Space E)} (S : Set E) (h : sites K ⊆ S) :
    IsEmbedding (fun p : K ↦ (base p.val, fun x : S ↦ z x.val p.val)) := by
  let f : K → Box × (S → ℝ) := fun p ↦ (base p.val, fun x ↦ z x.val p.val)
  have hc : Continuous f := (continuous_base.comp continuous_subtypeVal).prodMk
    (continuous_pi fun x ↦ (continuous_z x.val).comp continuous_subtypeVal)
  have hi : IsInducing f := by
    refine isInducing_iff_nhds.mpr fun p ↦ le_antisymm (hc.tendsto p).le_comap ?_
    have ht : Tendsto f (comap f (𝓝 (f p))) (𝓝 (f p)) := tendsto_comap
    apply tendsto_id'.mp
    rw [IsEmbedding.subtypeVal.tendsto_nhds_iff]
    refine tendsto_of_coordinates ht.fst_nhds ?_
    intro x hx
    exact tendsto_pi_nhds.mp ht.snd_nhds ⟨x, h ⟨p.val, p.property, hx⟩⟩
  exact hi.isEmbedding

/-- Countably many exceptional fibres imply second countability. -/
theorem secondCountable_of_sites {K : Set (Space E)} (h : (sites K).Countable) :
    SecondCountableTopology K := by
  have : Countable (sites K) := h.to_subtype
  exact (restricted_embedding (sites K) Subset.rfl).secondCountableTopology

end TopologyByExample.LuzinResolution
