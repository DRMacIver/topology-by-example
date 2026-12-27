/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecOrder
public import TopologyByExample.Cardinals.DenseIsolatedPoints

/-!
# Spread and extent in nodec spaces

Separate a discrete subset into two parts according as singleton closures
have empty or nonempty interior. The first part is closed and the second
indexes a cellular family. In a crowded T₀ space the latter also witnesses
a bound by extent.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Cardinal Topology

namespace TopologyByExample.Cardinals

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A closed discrete kernel for an open cover bounds its minimum subcover size. -/
theorem lindelofDegree_le_extent_of_vanDouwenD (h : VanDouwenDSpace X) :
    lindelofDegree X ≤ extent X := by
  refine (lindelofDegree_le_iff (aleph0_le_extent X)).mpr fun U ho hu ↦ ?_
  choose N hn hx using fun x : X ↦ mem_sUnion.mp (show x ∈ ⋃₀ U from hu.symm ▸ mem_univ x)
  obtain ⟨D, hc, hd, he⟩ := h N (fun x ↦ ⟨hx x, ho _ (hn x)⟩)
  refine ⟨N '' D, image_subset_iff.mpr (fun x _ ↦ hn x),
    mk_image_le.trans (mk_le_extent hc hd), ?_⟩
  exact (sUnion_image N D).trans he

private def somewhereDenseSingletons (X : Type u) [TopologicalSpace X] : Set X :=
  {x | x ∈ interior (closure ({x} : Set X))}

private theorem interior_pairwise {D : Set X} (hd : IsDiscrete D)
    {x y : X} (hx : x ∈ D) (hy : y ∈ D) (hne : x ≠ y) :
    Disjoint (interior (closure ({x} : Set X))) (interior (closure ({y} : Set X))) := by
  refine disjoint_left.mpr fun z hzx hzy ↦ ?_
  have hyx : y ∈ closure ({x} : Set X) :=
    interior_subset (specLE_iff_forall_isOpen.mp (interior_subset hzy) _ isOpen_interior hzx)
  obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd y hy
  have hyu : y ∈ U := (show y ∈ U ∩ D from he.symm ▸ mem_singleton y).1
  exact hne (he.le ⟨specLE_iff_forall_isOpen.mp hyx U hu hyu, hx⟩)

private theorem extent_remainder (h : NodecSpace X) {D : Set X} (hd : IsDiscrete D) :
    #(D \ somewhereDenseSingletons X : Set X) ≤ extent X := by
  have hr : IsDiscrete (D \ somewhereDenseSingletons X) := hd.mono sdiff_subset
  refine mk_le_extent (h.closed_discrete hr ?_ ?_) hr
  · intro x hx
    refine h _ (isNowhereDense_iff_forall_notMem_nhds.mpr ?_)
    rintro _ rfl hn
    exact hx.2 (mem_interior_iff_mem_nhds.mpr hn)
  exact fun x hx ho ↦ hx.2 (interior_maximal subset_closure ho (mem_singleton x))

/-- In any nodec space, cellularity and extent together bound spread. -/
theorem spread_le_of_nodec (hn : NodecSpace X)
    {κ : Cardinal.{u}} (hc : cellularity X ≤ κ) (he : extent X ≤ κ) : spread X ≤ κ := by
  have hk := (aleph0_le_cellularity X).trans hc
  refine (spread_le_iff hk).mpr fun D hd ↦ ?_
  let A := D ∩ somewhereDenseSingletons X
  let f : A → Set X := fun x ↦ interior (closure ({x.val} : Set X))
  have hdis {x y : A} (hne : x ≠ y) : Disjoint (f x) (f y) :=
    interior_pairwise hd x.property.1 y.property.1 (fun h ↦ hne (Subtype.ext h))
  have hfi : Function.Injective f := by
    intro x y hxy
    by_contra hne
    have hx : x.val ∈ f x := x.property.2
    exact disjoint_left.mp (hdis hne) hx (hxy ▸ hx)
  have hi : #A ≤ cellularity X := by
    rw [← mk_range_eq f hfi]
    apply mk_le_cellularity
    · rintro _ ⟨x, rfl⟩
      exact ⟨isOpen_interior, x.val, x.property.2⟩
    rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne
    exact hdis fun h ↦ hne (congrArg f h)
  have h := (mk_union_le _ _).trans ((add_le_add (hi.trans hc)
    ((extent_remainder hn hd).trans he)).trans (add_eq_self hk).le)
  unfold A at h
  rwa [inter_union_sdiff] at h

/-- Count closed points chosen in disjoint open sets, assuming there are no isolated points. -/
theorem spread_le_extent_of_nodec [T0Space X] (hn : NodecSpace X)
    (hi : ¬ HasIsolatedPoint X) : spread X ≤ extent X := by
  have hk := aleph0_le_extent X
  refine (spread_le_iff hk).mpr fun D hd ↦ ?_
  let A := D ∩ somewhereDenseSingletons X
  let U : A → Set X := fun x ↦ interior (closure ({x.val} : Set X))
  have hchoose (x : A) : ∃ y ∈ U x, IsClosed ({y} : Set X) := by
    have hx : x.val ∈ U x := x.property.2
    have hns : ¬ U x ⊆ {x.val} := fun hs ↦
      hi ⟨_, (Subset.antisymm hs (singleton_subset_iff.mpr hx)) ▸
        (show IsOpen (U x) from isOpen_interior)⟩
    obtain ⟨y, hy, hyx⟩ := not_subset.mp hns
    exact ⟨y, hy, (hn.closed_nonisolated (interior_subset hy) hyx).1⟩
  choose f hf hfc using hchoose
  have he {x y : A} (hxy : f y ∈ U x) : x = y := by
    by_contra hne
    exact disjoint_left.mp (interior_pairwise hd x.property.1 y.property.1
      (fun h ↦ hne (Subtype.ext h))) hxy (hf y)
  have hfi : Function.Injective f := fun x y h ↦ he (h ▸ hf x)
  have hdis : IsDiscrete (range f) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨x, rfl⟩
    refine ⟨U x, isOpen_interior, Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨hf x, mem_range_self x⟩)⟩
    rintro _ ⟨hxy, y, rfl⟩
    exact congrArg f (he hxy).symm
  have hcl : IsClosed (range f) := by
    refine hn.closed_discrete hdis ?_ (fun _ _ ho ↦ hi ⟨_, ho⟩)
    rintro _ ⟨x, rfl⟩
    exact hfc x
  have ha : #A ≤ extent X := by
    rw [← mk_range_eq f hfi]
    exact mk_le_extent hcl hdis
  have h := (mk_union_le _ _).trans
    ((add_le_add ha (extent_remainder hn hd)).trans (add_eq_self hk).le)
  unfold A at h
  rwa [inter_union_sdiff] at h

/-- In nodec spaces countable extent and the countable chain condition suffice
for countable spread. -/
theorem countableSpread_of_nodec_ccc (hn : NodecSpace X)
    (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    CountableSpread X :=
  spread_eq_aleph0_iff.mp (le_antisymm (spread_le_of_nodec hn
    (cellularity_eq_aleph0_iff.mpr hc).le (extent_eq_aleph0_iff.mpr he).le) (aleph0_le_spread X))

/-- In crowded T₀ nodec spaces countable extent suffices for countable spread. -/
theorem countableSpread_of_nodec_t0 [T0Space X] (hn : NodecSpace X)
    (hi : ¬ HasIsolatedPoint X) (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    CountableSpread X :=
  spread_eq_aleph0_iff.mp (le_antisymm ((spread_le_extent_of_nodec hn hi).trans_eq
    (extent_eq_aleph0_iff.mpr he)) (aleph0_le_spread X))

end TopologyByExample.Cardinals
