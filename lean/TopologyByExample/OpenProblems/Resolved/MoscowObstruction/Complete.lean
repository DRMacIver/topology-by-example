/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.MoscowObstruction.Motion
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import Mathlib.Tactic

/-!
# Completeness of the isometry group

Test a filter from an ambient group on each point, both forwards and backwards. Each evaluation
has Cauchy image. The closed embedding by pairs is Deklan Webster's, from
`Resolved/IsometryGroup.lean`. The proof of `raikov` is adapted from their proof of TBE-OP-1122 in
`Resolved/RealPowerComplete.lean`, which was written by Claude Opus 5.6 (Anthropic's AI model)
working under their direction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.MoscowObstruction

open ArhangelskiiTkachenkoGroups2

variable {E : Type} [MetricSpace E] [CompleteSpace E]

private theorem limits {F : Filter (E ≃ᵢ E)} [F.NeBot] (a : (E ≃ᵢ E) → E ≃ᵢ E)
    (ha : Tendsto (fun p : (E ≃ᵢ E) × (E ≃ᵢ E) ↦ (a p.1)⁻¹ * a p.2)
      (F ×ˢ F) (𝓝 1)) (x : E) :
    ∃ y, Tendsto (fun g ↦ a g x) F (𝓝 y) := by
  rw [← cauchy_map_iff_exists_tendsto, cauchy_map_iff',
    tendsto_uniformity_iff_dist_tendsto_zero]
  have h := ((eval_cont x).tendsto 1).comp ha
  have hd := tendsto_const_nhds (x := x) |>.dist h
  change Tendsto _ _ (𝓝 (dist x x)) at hd
  rw [dist_self] at hd
  refine hd.congr fun p ↦ ?_
  change dist x ((a p.1).symm (a p.2 x)) = dist (a p.1 x) (a p.2 x)
  rw [← (a p.1).dist_eq x ((a p.1).symm _), IsometryEquiv.apply_symm_apply]

/-- Every embedding into a Hausdorff topological group has closed range. -/
theorem raikov : IsRaikovCompleteGroup (E ≃ᵢ E) := by
  refine ⟨inferInstance, inferInstance, fun H _ _ φ _ _ hφ ↦ isClosed_of_closure_subset
    fun h hh ↦ ?_⟩
  let F := comap φ (𝓝 h)
  have : F.NeBot := comap_neBot_iff_frequently.mpr (mem_closure_iff_frequently.mp hh)
  have ht : Tendsto φ F (𝓝 h) := tendsto_comap
  have hc (a : (E ≃ᵢ E) → E ≃ᵢ E) (l : H) (ha : Tendsto (φ ∘ a) F (𝓝 l)) :
      Tendsto (fun p : (E ≃ᵢ E) × (E ≃ᵢ E) ↦ (a p.1)⁻¹ * a p.2)
        (F ×ˢ F) (𝓝 1) := by
    rw [hφ.isInducing.nhds_eq_comap, map_one, tendsto_comap_iff]
    have hv := (ha.comp tendsto_fst).inv.mul (ha.comp (tendsto_snd (f := F) (g := F)))
    rw [inv_mul_cancel] at hv
    exact hv.congr fun p ↦ by simp
  choose u hu using limits id (hc id h ht)
  have hi : Tendsto (φ ∘ Inv.inv) F (𝓝 h⁻¹) := ht.inv.congr fun x ↦ by simp
  choose v hv using limits Inv.inv (hc Inv.inv h⁻¹ hi)
  have hp : Tendsto IsometryGroup.pair F (𝓝 (u, v)) :=
    (tendsto_pi_nhds.mpr hu).prodMk_nhds (tendsto_pi_nhds.mpr hv)
  have hpair := IsometryGroup.isClosedEmbedding_pair (E := E)
  obtain ⟨g, hg⟩ := hpair.isClosed_range.mem_of_tendsto hp
    (Eventually.of_forall fun _ ↦ mem_range_self _)
  rw [← hg] at hp
  have he : Tendsto id F (𝓝 g) := hpair.isEmbedding.tendsto_nhds_iff.mpr hp
  exact ⟨g, tendsto_nhds_unique ((hφ.continuous.tendsto g).comp he) ht⟩

/-- Closed and Gδ-dense implies surjective. -/
theorem strong {G : Type} [Group G] [TopologicalSpace G] (h : IsRaikovCompleteGroup G) :
    IsStrongPTGroup G := by
  refine ⟨h.1, h.2.1, fun H _ _ φ hg ht he hd ↦ ?_⟩
  have hu : range φ = univ := by
    apply eq_univ_of_forall
    intro x
    by_contra hx
    obtain ⟨_, ha, hb⟩ := hd _ (h.2.2 H φ hg ht he).isOpen_compl.isGδ ⟨x, hx⟩
    exact ha hb
  rw [hu]
  intro f
  exact ⟨⟨fun x ↦ f ⟨x, mem_univ _⟩, f.continuous.comp
    (continuous_id.subtype_mk fun _ ↦ mem_univ _)⟩, fun _ ↦ rfl⟩

end TopologyByExample.OpenProblems.Resolved.MoscowObstruction
