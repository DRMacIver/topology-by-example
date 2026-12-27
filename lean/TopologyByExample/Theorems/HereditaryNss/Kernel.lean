/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HereditaryNss.Compact
public import TopologyByExample.Theorems.HereditaryNss.Quotient

/-!
# Reduction to a central compact kernel

Apply the compact theorem inside one fixed compact kernel. Pulling back
two neighbourhood tests controls a second kernel in the ambient group
and then inside the first.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- Arbitrarily small compact normal subgroups with NSS quotient. -/
def Kernels (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  ∀ U ∈ 𝓝 (1 : G), ∃ K : Subgroup G, ∃ _ : K.Normal,
    IsCompact (K : Set G) ∧ (K : Set G) ⊆ U ∧ Small (G ⧸ K)

/-- A normal subgroup with trivial identity component in a connected group is central. -/
theorem central_of_component [ConnectedSpace G] {K : Subgroup G} [K.Normal]
    (he : component K = ⊥) : K ≤ Subgroup.center G := by
  intro k hk
  apply Subgroup.mem_center_iff.mpr
  intro g
  let f := fun x : G ↦ x * k * x⁻¹ * k⁻¹
  have hf : Continuous f := by unfold f; fun_prop
  have hs : range f ⊆ K := by
    rintro _ ⟨x, rfl⟩
    exact K.mul_mem (Subgroup.Normal.conj_mem _ hk x) (K.inv_mem hk)
  have h₁ : 1 ∈ range f := ⟨1, by simp [f]⟩
  have hc := subset_component hs h₁ (isPreconnected_range hf)
  have hi : f g = 1 := Subgroup.mem_bot.mp (he ▸ hc (mem_range_self g))
  exact mul_inv_eq_iff_eq_mul.mp (mul_inv_eq_one.mp hi)

/-- One small enough compact kernel inside a previously chosen kernel has
trivial identity component, and so is central. -/
theorem central_kernel [T2Space G] [ConnectedSpace G] (h : AllTest G) (hs : Kernels G) :
    ∃ K : Subgroup G, ∃ _ : K.Normal, IsCompact (K : Set G) ∧ Small (G ⧸ K) ∧
      component K = ⊥ ∧ K ≤ Subgroup.center G := by
  obtain ⟨M, hm, hc, -, ht⟩ := hs univ univ_mem
  have : CompactSpace M := isCompact_iff_compactSpace.mp hc
  obtain ⟨U, hu, hU⟩ := quotient_controls M ht
  obtain ⟨N, hn, he⟩ := compact_kernel (h.subgroup M)
  obtain ⟨V, hv, h₁, ht⟩ := controls_subgroups hn
  obtain ⟨W, hw, hW⟩ := (mem_nhds_subtype _ (1 : M) V).mp (hv.mem_nhds (h₁ N.one_mem))
  obtain ⟨K, hk, hK, hsub, hq⟩ := hs _ (inter_mem hu hw)
  have hkm := hU K (hsub.trans inter_subset_left)
  have hkn : K.comap M.subtype ≤ N :=
    ht _ (fun x hx ↦ hW (hsub (show (x : G) ∈ K from hx)).2)
  let f := Subgroup.inclusion hkm
  have hf : Continuous f := continuous_subtypeVal.subtype_mk _
  let D := connectedComponent (1 : K)
  have hD : f '' D ⊆ N := by
    rintro _ ⟨x, _, rfl⟩
    exact hkn (show f x ∈ K.comap M.subtype from x.property)
  have hbot : component K = ⊥ := by
    refine bot_unique ?_
    rintro _ ⟨x, hx, rfl⟩
    have hin : f x ∈ component N := subset_component hD ⟨1, mem_connectedComponent, map_one f⟩
      (isPreconnected_connectedComponent.image _ hf.continuousOn) (mem_image_of_mem _ hx)
    rw [he] at hin
    exact Subgroup.mem_bot.mpr (congrArg Subtype.val (Subgroup.mem_bot.mp hin))
  exact ⟨K, hk, hK, hq, hbot, central_of_component hbot⟩

end TopologyByExample.HereditaryNss
