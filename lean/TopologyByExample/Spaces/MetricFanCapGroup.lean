/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MetricFanCap
public import TopologyByExample.Theorems.CompactOpenShifts

/-!
# Extending homeomorphisms of the metric fan

Each homeomorphism fixes the vertex and extends by fixing the second
limit. On this subgroup the compact-open topology is exactly the
original compact-open topology of the fan.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.MetricFanCap

open MetricFan Space

private abbrev H := MetricFan ≃ₜ MetricFan

private def act (e : H) : Space → Space
  | apex => apex
  | base x => base (e x)

private theorem fixed (e : H) : e vertex = vertex := by
  by_contra he
  have h := (open_nonvertex he).preimage e.continuous
  rw [← image_singleton, preimage_image_eq _ e.injective] at h
  exact not_isOpen_singleton_vertex h

private theorem continuous_act (e : H) : Continuous (act e) := by
  refine continuous_def.mpr fun U hu ↦ ⟨hu.1.preimage e.continuous, ?_⟩
  intro h x hx
  exact hu.2 h (e x) fun he ↦ hx (e.injective (he.trans (fixed e).symm))

private def extend (e : H) : Space ≃ₜ Space where
  toFun := act e
  invFun := act e.symm
  left_inv := by rintro (_ | x) <;> simp [act]
  right_inv := by rintro (_ | x) <;> simp [act]
  continuous_toFun := continuous_act e
  continuous_invFun := continuous_act e.symm

private theorem vertex_cases (e f : H) {U : Set Space} (hu : IsOpen U) (ha : apex ∈ U)
    {x : Space} (hx : extend e x ∈ U) : extend f x ∈ U := by
  cases x with
  | apex => exact ha
  | base x =>
    change base (e x) ∈ U at hx
    change base (f x) ∈ U
    by_cases he : x = vertex
    · rw [he, fixed] at hx ⊢
      exact hx
    exact hu.2 ha (f x) fun h ↦ he (f.injective (h.trans (fixed f).symm))

private theorem continuous_extend_iff {Y : Type} [TopologicalSpace Y] (f : Y → H) :
    let : TopologicalSpace H := compactOpenHomeoTopology MetricFan
    let : TopologicalSpace (Space ≃ₜ Space) := compactOpenHomeoTopology Space
    Continuous (extend ∘ f) ↔ Continuous f := by
  let : TopologicalSpace H := compactOpenHomeoTopology MetricFan
  let : TopologicalSpace (Space ≃ₜ Space) := compactOpenHomeoTopology Space
  simp only [continuous_iff_continuousAt, ContinuousAt, nhds_induced,
    tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen]
  constructor
  · intro h y K hk U hu hku
    have hm : MapsTo (extend (f y)) (base '' K) (base '' U) := by
      rintro _ ⟨x, hx, rfl⟩
      exact ⟨_, hku hx, rfl⟩
    filter_upwards [h y _ (hk.image embedding.continuous) _ (embedding.isOpenMap _ hu) hm]
      with z hz x hx
    obtain ⟨w, hw, he⟩ := hz (mem_image_of_mem base hx)
    exact (show w = f z x from base.inj he) ▸ hw
  intro h y K hk U hu hku
  by_cases ha : apex ∈ U
  · exact Eventually.of_forall fun z _ hx ↦ vertex_cases (f y) (f z) hu ha (hku hx)
  have he : base '' (base ⁻¹' K) = K := image_preimage_eq_of_subset fun x hx ↦ by
    cases x with
    | apex => exact (ha (hku hx)).elim
    | base x => exact mem_range_self _
  have hc : IsCompact (base ⁻¹' K) := embedding.isEmbedding.isCompact_iff.mpr (he.symm ▸ hk)
  filter_upwards [h y _ hc _ hu.1 (fun _ hx ↦ hku hx)] with z hz
  rintro (_ | x) hx
  · exact (ha (hku hx)).elim
  exact hz hx

private theorem reflects (h : CompactOpenHomeoGroup Space) : CompactOpenHomeoGroup MetricFan := by
  let : TopologicalSpace H := compactOpenHomeoTopology MetricFan
  let : TopologicalSpace (Space ≃ₜ Space) := compactOpenHomeoTopology Space
  have hc : Continuous extend := (continuous_extend_iff id).mpr continuous_id
  constructor
  · apply (continuous_extend_iff _).mp
    have he : (fun p : H × H ↦ extend (p.1.trans p.2)) =
        fun p ↦ (extend p.1).trans (extend p.2) := by
      ext p x
      cases x <;> rfl
    rw [Function.comp_def, he]
    exact h.continuous_comp.comp ((hc.comp continuous_fst).prodMk (hc.comp continuous_snd))
  · apply (continuous_extend_iff _).mp
    exact h.continuous_symm.comp hc

public theorem not_compactOpen : ¬ CompactOpenHomeoGroup Space := by
  intro h
  have := reflects h
  have := CompactOpenShifts.compactSpace_of_dense_isolated dense_points
    (fun h ↦ not_isOpen_singleton_vertex (isOpen_discrete _))
  exact not_weaklyLocallyCompactSpace inferInstance

end TopologyByExample.MetricFanCap
