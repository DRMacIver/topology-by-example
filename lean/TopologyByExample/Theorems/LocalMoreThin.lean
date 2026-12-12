/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.NestedRectangles

/-!
# Connected subsets with empty interior in orderable neighbourhoods

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LocalMore


private theorem has_interior {X : Type*} [LinearOrder X] [TopologicalSpace X] [OrderTopology X]
    {s : Set X} (hs : IsPreconnected s) (hi : s.Infinite) :
    ∃ x ∈ s, s ∈ 𝓝 x := by
  classical
  have between {a b c : X} (ha : a ∈ s) (hb : b ∈ s) (hc : c ∈ s) (h : a < b)
      (h' : b < c) : ∃ x ∈ s, s ∈ 𝓝 x :=
    ⟨b, hb, mem_of_superset (Ioo_mem_nhds h h')
      (Ioo_subset_Icc_self.trans (hs.ordConnected.out ha hc))⟩
  obtain ⟨a, ha, b, hb, hab⟩ : ∃ a ∈ s, ∃ b ∈ s, a < b := by
    obtain ⟨a, ha⟩ := hi.nonempty
    obtain ⟨b, hb, h⟩ := hi.exists_notMem_finset {a}
    rcases lt_or_gt_of_ne (show b ≠ a by simpa using h) with h | h
    · exact ⟨_, hb, _, ha, h⟩
    · exact ⟨_, ha, _, hb, h⟩
  obtain ⟨c, hc, h⟩ := hi.exists_notMem_finset {a, b}
  simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at h
  rcases lt_or_gt_of_ne h.1 with h' | h'
  · exact between hc ha hb h' hab
  rcases lt_or_gt_of_ne h.2 with h'' | h''
  · exact between ha hc hb h' h''
  · exact between ha hb hc hab h''

private theorem thin {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T1Space X]
    [LocallyConnectedSpace X] (x : X) [(𝓝[≠] x).NeBot] {f : X → Y} (hf : Continuous f)
    (hi : Function.Injective f) (h : ∀ᶠ z in 𝓝 x, range f ∉ 𝓝 (f z)) :
    ¬ LocallyOrderableSpace Y := by
  intro hl
  obtain ⟨U, hu, o, ho⟩ := hl.out (f x)
  obtain ⟨W, hw, hc, hs⟩ := locallyConnectedSpace_iff_connected_subsets.mp
    (inferInstance : LocallyConnectedSpace X) x _
      (inter_mem (hf.continuousAt.preimage_mem_nhds (interior_mem_nhds.mpr hu)) h)
  let g : W → U := fun z ↦ ⟨f z, interior_subset (hs z.property).1⟩
  have hg : Continuous g := (hf.comp continuous_subtypeVal).subtype_mk _
  have hinj : Function.Injective g := fun _ _ e ↦ Subtype.ext (hi (congrArg Subtype.val e))
  have : PreconnectedSpace W := isPreconnected_iff_preconnectedSpace.mp hc
  have : Infinite W := (infinite_of_mem_nhds x hw).to_subtype
  obtain ⟨_, ⟨z, rfl⟩, hz⟩ := has_interior (isPreconnected_range hg)
    (infinite_range_of_injective hinj)
  rw [nhds_subtype_eq_comap] at hz
  obtain ⟨V, hv, hsV⟩ := mem_comap.mp hz
  apply (hs z.property).2
  refine mem_of_superset (inter_mem hv (mem_interior_iff_mem_nhds.mp (hs z.property).1)) ?_
  rintro y ⟨h₁, h₂⟩
  obtain ⟨w, he⟩ := hsV (show (⟨y, h₂⟩ : U) ∈ _ from h₁)
  exact ⟨w.val, congrArg Subtype.val he⟩

open AlexandroffDuplicate in
/-- The inner circle has no relative interior at any point of the duplicate. -/
theorem concentric : ¬ LocallyOrderableSpace ConcentricCircles := by
  have := Circle.nontrivial
  apply thin (1 : Circle) continuous_inner (fun _ _ h ↦ inner_inj.mp h)
  apply Eventually.of_forall
  intro y hy
  obtain ⟨W, hw, hs⟩ := mem_nhds_inner_iff.mp hy
  obtain ⟨z, hz, hn⟩ := (infinite_of_mem_nhds y hw).exists_notMem_finset {y}
  obtain ⟨w, he⟩ := hs (outer z) hz (fun he ↦ hn (by simp [outer_inj.mp he]))
  exact inner_ne_outer _ _ he

open NestedRectangles in
/-- The vertical limit line has empty interior even near its midpoint. -/
theorem nested : ¬ LocallyOrderableSpace NestedRectangles := by
  let f : ℝ → NestedRectangles := fun t ↦ ⟨(1, t), .inl (show |(1 : ℝ)| = 1 from abs_one)⟩
  have hc : Continuous f := (continuous_const.prodMk continuous_id).subtype_mk _
  have hi : Function.Injective f := fun _ _ h ↦ congrArg
    (fun z : NestedRectangles ↦ z.val.2) h
  apply thin 0 hc hi
  filter_upwards [Ioo_mem_nhds (show (-1 : ℝ) < 0 by norm_num) one_pos] with t ht
  intro h
  let g : ℕ → NestedRectangles := fun n ↦ ⟨(halfWidth n, t), .inr <|
    mem_iUnion.mpr ⟨n, .inl ⟨abs_of_pos (halfWidth_pos n),
      (abs_lt.mpr ht).le.trans (by simp)⟩⟩⟩
  have hg : Tendsto g atTop (𝓝 (f t)) :=
    tendsto_subtype_rng.mpr (tendsto_halfWidth.prodMk_nhds tendsto_const_nhds)
  obtain ⟨n, u, hu⟩ := (hg.eventually (eventually_mem_set.mpr h)).exists
  exact (halfWidth_lt_one n).ne' (congrArg (fun z : NestedRectangles ↦ z.val.1) hu)

end TopologyByExample.LocalMore
