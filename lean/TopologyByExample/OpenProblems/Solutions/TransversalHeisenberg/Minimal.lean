/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.TransversalHeisenberg.Topologies

/-!
# Minimality of the compact-by-discrete topology

In any coarser Hausdorff group topology, compactness of the product factor makes its commutators
with small elements uniformly small. They take values in the finite center, so they vanish.
The resulting compact open subgroup determines the original topology.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section
noncomputable section
open Set Filter TopologicalSpace Topology Function
namespace TopologyByExample.OpenProblems.Solutions.TransversalHeisenberg

/-- A compact neighborhood for a finer group topology determines it if the compact set is
still a neighborhood in the coarser Hausdorff group topology. -/
theorem eq_of_compact_neighborhood {G : Type*} [Group G]
    (t₀ t : TopologicalSpace G) (hle : t₀ ≤ t) (h₀ : @IsTopologicalGroup G t₀ _)
    (h₁ : @IsTopologicalGroup G t _) (h₂ : @T2Space G t)
    (K : Set G) (hc : @IsCompact G t₀ K) (hn : K ∈ @nhds _ t 1) : t = t₀ := by
  apply le_antisymm _ hle
  intro U hU
  apply isOpen_iff_mem_nhds.mpr
  intro g hg
  let L := (fun x : G => g * x) '' K
  have hL : L ∈ 𝓝 g := by
    have hmap := (Homeomorph.mulLeft g).map_nhds_eq (1 : G)
    change map (fun x => g * x) (𝓝 1) = 𝓝 (g * 1) at hmap
    rw [mul_one] at hmap
    rw [← hmap]
    exact Filter.image_mem_map hn
  have hL₀ : @IsCompact G t₀ L := by
    let : TopologicalSpace G := t₀
    exact hc.image (continuous_const.mul continuous_id)
  have hC₀ : @IsCompact G t₀ (L \ U) := @IsCompact.diff _ t₀ _ _ hL₀ hU
  have hC : IsClosed (L \ U) := by
    have hid : @Continuous G G t₀ t id := continuous_id_of_le hle
    simpa only [image_id] using (@IsCompact.image _ _ t₀ t _ _ hC₀ hid).isClosed
  filter_upwards [hL,hC.isOpen_compl.mem_nhds (show g ∈ (L \ U)ᶜ from fun h => h.2 hg)]
    with x hx hx'
  exact Classical.byContradiction fun hu => hx' ⟨hx,hu⟩

lemma compact_K : @IsCompact H first (K : Set H) := by
  let : TopologicalSpace D := ⊥
  let : TopologicalSpace H := first
  let f := fun p : E × B => H.mk 0 p.1 p.2
  have hf : Continuous f := coord_emb.continuous_iff.mpr
    (continuous_const.prodMk (continuous_fst.prodMk continuous_snd))
  have he : range f = (K : Set H) := by
    ext g
    constructor
    · rintro ⟨p,rfl⟩
      rfl
    · intro hg
      refine ⟨(g.e,g.z),?_⟩
      have h : g.d = 0 := hg
      cases g
      simp_all [f]
  rw [← he]
  exact isCompact_range hf

lemma axis_cont : @Continuous E H _ first axis := by
  let : TopologicalSpace D := ⊥
  let : TopologicalSpace H := first
  exact coord_emb.continuous_iff.mpr (continuous_const.prodMk
    (continuous_id.prodMk continuous_const))

theorem first_minimal : @IsMinimalGroup H _ first := by
  refine ⟨first_group, first_t2, ?_⟩
  intro t hle ht h₂
  apply eq_of_compact_neighborhood first t hle first_group ht h₂ K compact_K
  let a : B → H := fun z => ⟨0,0,z⟩
  let C := a '' ({0} : Set B)ᶜ
  have hC : IsClosed C := (Set.toFinite _).image a |>.isClosed
  let q := fun p : H × E => p.1 * axis p.2 * p.1⁻¹ * (axis p.2)⁻¹
  have ha : Continuous (fun e : E => axis e) :=
    @Continuous.comp _ _ _ _ first t _ id (continuous_id_of_le hle) axis_cont
  have hq : Continuous q := by
    dsimp only [q]
    fun_prop
  have hzero : ({1} : Set H) ×ˢ (univ : Set E) ⊆ q ⁻¹' Cᶜ := by
    rintro ⟨g,e⟩ ⟨hg,_⟩ ⟨z,hz,he⟩
    change g = 1 at hg
    subst g
    rw [show q (1,e) = 1 by simp [q]] at he
    exact hz (congrArg H.z he)
  obtain ⟨U,V,hU,_,h₁,hV,hs⟩ := generalized_tube_lemma isCompact_singleton isCompact_univ
    (hC.isOpen_compl.preimage hq) hzero
  filter_upwards [hU.mem_nhds (h₁ (mem_singleton 1))] with g hg
  change g.d = 0
  ext e
  by_contra hne
  have h := hs (show (g,e) ∈ U ×ˢ V from ⟨hg,hV (mem_univ _)⟩)
  apply h
  refine ⟨g.d e, hne, ?_⟩
  exact (comm_axis g e).symm

end TopologyByExample.OpenProblems.Solutions.TransversalHeisenberg
