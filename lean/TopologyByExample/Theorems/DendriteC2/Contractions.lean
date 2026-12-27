/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteC2.Families
public import TopologyByExample.Theorems.DendriteC2.Regions

/-!
# Connectedness of the regions and the component partition

Each piece supported on an open edge contracts to a point by affine
interpolation in coordinates on the closed edge. Contracting the two
pieces together gives paths inside each region.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.NFoldCells

namespace TopologyByExample.DendriteC2

variable {X : Type*} [TopologicalSpace X] [Tree X] [Nontrivial X]
  {K : Member X} {e f : Edge X}

private theorem convex_mem {S : Set unitInterval} (hs : IsPreconnected S)
    {x y : unitInterval} (hx : x ∈ S) (hy : y ∈ S) (t : unitInterval) :
    Icc.convexComb x y t ∈ S := by
  rcases le_total x y with h | h
  · exact hs.Icc_subset hx hy ⟨Icc.le_convexComb h t, Icc.convexComb_le h t⟩
  · rw [← Icc.convexComb_symm]
    exact hs.Icc_subset hy hx ⟨Icc.le_convexComb h _, Icc.convexComb_le h _⟩

/-- A subcontinuum on an edge can shrink continuously to a prescribed point
of the edge, staying within the edge. -/
theorem contract {x : X} {A : Set X} (hx : x ∈ e.val) (hc : IsCompact A)
    (ha : IsConnected A) (hs : A ⊆ e.val) :
    ∃ F : unitInterval → Set X, Family F ∧ F 0 = A ∧ F 1 = {x} ∧ ∀ t, F t ⊆ e.val := by
  obtain ⟨g, hg, hr⟩ := e.param
  have sub : e.val ⊆ range g := subset_closure.trans hr.symm.subset
  obtain ⟨u, rfl⟩ := sub hx
  let S := g ⁻¹' A
  have he : g '' S = A := image_preimage_eq_of_subset (hs.trans sub)
  have hS : IsConnected S :=
    ⟨ha.nonempty.preimage' (hs.trans sub), hg.isInducing.isPreconnected_image.mp
      (he.symm ▸ ha.isPreconnected)⟩
  have hSc : IsCompact S := (hc.isClosed.preimage hg.continuous).isCompact
  have hp : IsPreconnected (g ⁻¹' e.val) :=
    hg.isInducing.isPreconnected_image.mp (by
      rw [image_preimage_eq_of_subset sub]
      exact e.connected.isPreconnected)
  let h (z : unitInterval × unitInterval) := g (Icc.convexComb z.2 u z.1)
  have hh : Continuous h :=
    hg.continuous.comp (Icc.continuous_convexComb_prod.comp
      (continuous_snd.prodMk (continuous_const.prodMk continuous_fst)))
  refine ⟨fun t ↦ (fun s ↦ h (t, s)) '' S, ⟨varies_image hSc hh,
    fun t ↦ hSc.image (hh.comp (continuous_const.prodMk continuous_id)),
    fun t ↦ hS.image _ (hh.comp (continuous_const.prodMk continuous_id)).continuousOn⟩, ?_, ?_, ?_⟩
  · simpa [h] using he
  · simp [h, hS.nonempty]
  · rintro t _ ⟨s, hs', rfl⟩
    exact convex_mem hp (hs hs') hx t

/-- Contract a member of a region to the same two-point member. -/
theorem region_preconnected (e f : Edge X) : IsPreconnected (region e f) := by
  obtain ⟨x, hx⟩ := e.connected.nonempty
  obtain ⟨y, hy⟩ := f.connected.nonempty
  apply isPreconnected_of_forall (Member.pair x y)
  intro L hl
  have hd : e.val = f.val ∨ Disjoint e.val f.val := by
    by_cases h : e = f
    · exact .inl (congrArg Subtype.val h)
    · exact .inr (Edge.disjoint h)
  obtain ⟨A, B, hc, ha, hd', hb, he, hs, ht⟩ := split_window e.isOpen f.isOpen hd hl
  obtain ⟨F, hf, hf₀, hf₁, hF⟩ := contract hx hc ha hs
  obtain ⟨G, hg, hg₀, hg₁, hG⟩ := contract hy hd' hb ht
  refine ⟨range (combine hf hg), ?_, ⟨1, Member.ext ?_⟩, ⟨0, Member.ext ?_⟩,
    isPreconnected_range (continuous_combine hf hg)⟩
  · rintro _ ⟨t, rfl⟩
    exact in_window rfl (hf.connected t).nonempty (hg.connected t).nonempty (hF t) (hG t)
  · exact congrArg₂ (· ∪ ·) hf₁ hg₁
  · exact (congrArg₂ (· ∪ ·) hf₀ hg₀).trans he.symm

/-- For any description of the regular members, the component through a member
of a region is precisely that region. -/
theorem region_component {S : Set (Member X)} (hs : ∀ K, K ∈ S ↔ K.val ⊆ regular X)
    (hk : K ∈ region e f) : connectedComponentIn S K = region e f := by
  let T := ⋃₀ {C | ∃ g h : Edge X, C = region g h ∧ C ≠ region e f}
  have ht : IsOpen T := by
    apply isOpen_sUnion
    rintro _ ⟨g, h, rfl, -⟩
    exact region_open g h
  have hd : Disjoint (region e f) T := by
    refine disjoint_left.mpr ?_
    rintro L hl ⟨_, ⟨g, h, rfl, hn⟩, hL⟩
    exact hn (region_eq hL hl)
  have sub : S ⊆ region e f ∪ T := by
    intro L hl
    obtain ⟨g, h, hm⟩ := in_region ((hs L).mp hl)
    by_cases he : region g h = region e f
    · exact .inl (he ▸ hm)
    · exact .inr ⟨_, ⟨g, h, rfl, he⟩, hm⟩
  have incl : region e f ⊆ S := fun L hl ↦ (hs L).mpr (region_subset hl)
  refine Subset.antisymm ?_ ((region_preconnected e f).subset_connectedComponentIn hk incl)
  exact (isPreconnected_connectedComponentIn.subset_or_subset (region_open e f) ht hd
    ((connectedComponentIn_subset S K).trans sub)).resolve_right
    fun h ↦ disjoint_left.mp hd hk (h (mem_connectedComponentIn (incl hk)))

end TopologyByExample.DendriteC2
