/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivateExtension
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.CoherentAlexandrovProduct

/-!
# Directed sets of ultrafilter limits in private extensions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrivateExtension

variable {X : Type*} [TopologicalSpace X]

/-- A common generalisation of two limits witnesses compactness in their intersection. -/
theorem _root_.TopologyByExample.coherentSpace_of_directed_limits
    (h : ∀ (f : Ultrafilter X) (x y : X), f.toFilter ≤ 𝓝 x → f.toFilter ≤ 𝓝 y →
      ∃ z : X, f.toFilter ≤ 𝓝 z ∧ z ⤳ x ∧ z ⤳ y) :
    CoherentSpace X := by
  refine ⟨fun K L hk sk hl sl ↦ isCompact_iff_ultrafilter_le_nhds.mpr fun f hf ↦ ?_⟩
  obtain ⟨x, hx, hfx⟩ := hk.ultrafilter_le_nhds f (hf.trans (principal_mono.mpr inter_subset_left))
  obtain ⟨y, hy, hfy⟩ := hl.ultrafilter_le_nhds f (hf.trans (principal_mono.mpr inter_subset_right))
  obtain ⟨z, hz, hzx, hzy⟩ :=
    h f x y hfx hfy
  exact ⟨z, ⟨isSaturated_iff_forall_specLE.mp sk _ hx _ (specLE_iff_specializes.mpr hzx),
    isSaturated_iff_forall_specLE.mp sl _ hy _ (specLE_iff_specializes.mpr hzy)⟩, hz⟩

/-- A focal point and all its generalisations keep the attached leaves. -/
theorem hasFocalPoint_iff : HasFocalPoint (PrivateExtension X) ↔ HasFocalPoint X := by
  refine ⟨fun _ ↦ HasFocalPoint.map continuous_proj (fun x ↦ ⟨base x, rfl⟩), fun h ↦ ?_⟩
  obtain ⟨x, hx⟩ := h.out
  refine ⟨base x, fun z ↦ specializes_iff_forall_open.mpr fun _ ho hm ↦ ?_⟩
  exact expand_subset ho (show proj z ∈ base ⁻¹' _ from (hx (proj z)).mem_open ho.1 hm)

/-- The private extension preserves directedness of each ultrafilter's set of limits. -/
theorem directed_limits
    (h : ∀ (f : Ultrafilter X) (x y : X), f.toFilter ≤ 𝓝 x → f.toFilter ≤ 𝓝 y →
      ∃ z : X, f.toFilter ≤ 𝓝 z ∧ z ⤳ x ∧ z ⤳ y)
    (f : Ultrafilter (PrivateExtension X)) (x y : PrivateExtension X)
    (hx : f.toFilter ≤ 𝓝 x) (hy : f.toFilter ≤ 𝓝 y) :
    ∃ z, f.toFilter ≤ 𝓝 z ∧ z ⤳ x ∧ z ⤳ y := by
  by_cases hp : ∃ z, f = pure z
  · obtain ⟨z, rfl⟩ := hp
    exact ⟨z, pure_le_nhds _, specializes_iff_pure.mpr hx, specializes_iff_pure.mpr hy⟩
  have orig (a : PrivateExtension X) (ha : f.toFilter ≤ 𝓝 a) : ∃ b, a = base b := by
    cases a with
    | base b => exact ⟨b, rfl⟩
    | leaf b i =>
      obtain ⟨y, _, e⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton _)
        (ha ((open_leaf b i).mem_nhds rfl))
      exact (hp ⟨y, e⟩).elim
  obtain ⟨a, rfl⟩ := orig x hx
  obtain ⟨b, rfl⟩ := orig y hy
  obtain ⟨c, hc, hca, hcb⟩ := h (f.map proj) a b
    ((continuous_proj.tendsto (base a)).mono_left hx)
    ((continuous_proj.tendsto (base b)).mono_left hy)
  refine ⟨base c, le_nhds_iff.mpr fun U hu ho ↦ ?_, hca.map embedding.continuous,
    hcb.map embedding.continuous⟩
  exact mem_of_superset (show expand (base ⁻¹' U) ∈ f from hc (ho.1.mem_nhds hu))
    (expand_subset ho)

end TopologyByExample.PrivateExtension
