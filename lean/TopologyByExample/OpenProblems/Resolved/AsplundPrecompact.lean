/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.Theorems.Banach.Asplund.Binary
import TopologyByExample.Theorems.Banach.Asplund.RightUniform

/-!
# Right uniformly continuous Asplund coefficients and precompactness

A nonprecompact group admits a bounded right uniformly continuous function
whose right translates realize arbitrary finite binary patterns on a sequence.
A coefficient of an isometric representation on an Asplund space cannot
have this property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Set Topology
open TopologyByExample.Banach TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.OpenProblems.Resolved.AsplundPrecompact

private theorem right_uniform {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    {f : G → ℝ} (hf : @UniformContinuous G ℝ (IsTopologicalGroup.rightUniformSpace G) _ f) :
    IsRightUnifCont f := by
  intro ε hε
  have h : {p : G × G | dist (f p.1) (f p.2) < ε} ∈
      comap (fun p : G × G ↦ p.2 * p.1⁻¹) (𝓝 1) :=
    hf (Metric.dist_mem_uniformity hε)
  obtain ⟨U, hu, hsub⟩ := mem_comap.mp h
  obtain ⟨W, hw, ho, h₁⟩ := mem_nhds_iff.mp hu
  refine ⟨W, ho, h₁, fun x y hxy ↦ ?_⟩
  rw [← Real.dist_eq, dist_comm]
  exact hsub (show (y, x) ∈ _ from hw hxy)

/-- TBE-OP-2839. If every bounded right uniformly continuous real function is
an Asplund coefficient, the group is precompact. -/
theorem op2839 : MegrelishviliRucEqAsplundImpliesPrecompact := by
  classical
  intro G _ _ hG _ h
  refine ⟨hG, fun V hV h₁ ↦ ?_⟩
  by_contra hn
  have hv (L : Finset G) : ∃ g, ∀ l ∈ L, l * g ∉ V := by
    by_contra! hc
    refine hn ⟨L.image (·⁻¹), eq_univ_of_forall fun g ↦ ?_⟩
    obtain ⟨l, hl, hg⟩ := hc g
    exact mem_iUnion₂.mpr ⟨l⁻¹, Finset.mem_image_of_mem _ hl, l * g, hg,
      inv_mul_cancel_left l g⟩
  obtain ⟨f, a, hf, hb, hp⟩ := exists_right_uniform_binary (hV.mem_nhds h₁) hv
  obtain ⟨E, hE, hR, ρ, v, ψ, hA, hs, he⟩ := h f (right_uniform hf)
    ⟨1, fun x ↦ (abs_of_nonneg (hb x).1).trans_le (hb x).2⟩
  let π (g : G) : E →L[ℝ] E :=
    LinearMap.mkContinuous
      { toFun := (ρ g).val
        map_add' := (ρ g).property.1
        map_smul' := (ρ g).property.2.1 }
      1 (fun x ↦ by rw [one_mul]; exact ((ρ g).property.2.2.2 x).le)
  refine IsAsplund.not_binary_coefficient hA.2 π (fun g ↦ (ρ g).property.2.2.2)
    hs.2.2 v ψ a ?_
  intro t ht F
  obtain ⟨b, hb⟩ := hp t ht F
  exact ⟨b, fun i hi ↦ (he _).symm.trans (hb i hi)⟩

end TopologyByExample.OpenProblems.Resolved.AsplundPrecompact
