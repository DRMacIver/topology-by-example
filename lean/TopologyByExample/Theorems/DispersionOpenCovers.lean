/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.DispersionDensity
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.WeaklyLindelof
import TopologyByExample.Theorems.SparseTwin013

/-!
# Open covers and countable dispersion sets

Every open set disjoint from a dispersion set consists of isolated points in
a locally connected space. In a nontrivial connected space each such point
specialises to a point of the dispersion set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.DispersionOpenCovers

variable {X : Type*} [TopologicalSpace X] [LocallyConnectedSpace X] {D : Set X}

/-- An open set disjoint from a dispersion set consists of isolated points. -/
theorem isolated (hd : IsTotallyDisconnected Dᶜ)
    {U : Set X} (ho : IsOpen U) {x : X} (hx : x ∈ U) (hm : ¬ (U ∩ D).Nonempty) :
    IsOpen ({x} : Set X) := by
  obtain ⟨V, hVU, hv, hxv, hvconn⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp ‹LocallyConnectedSpace X›
      x U (ho.mem_nhds hx)
  have hs := hd V (fun y hy hyD ↦ hm ⟨y, hVU hy, hyD⟩) hvconn.isPreconnected
  have heq : V = {x} :=
    Subset.antisymm (fun _ hy ↦ hs hy hxv) (singleton_subset_iff.mpr hxv)
  exact heq ▸ hv

omit [LocallyConnectedSpace X] in
/-- Outside a dispersion set a point has no other specialisation in the complement. -/
theorem punctured_subset (hd : IsTotallyDisconnected Dᶜ)
    {x : X} (hx : x ∉ D) : closure ({x} : Set X) \ {x} ⊆ D := by
  rintro y ⟨hy, hne⟩
  by_contra hyD
  have hc : IsPreconnected ({x, y} : Set X) :=
    (isPreconnected_singleton (x := x)).subset_closure
      (singleton_subset_iff.mpr (mem_insert _ _))
      (insert_subset (subset_closure rfl) (singleton_subset_iff.mpr hy))
  exact hne (hd _ (insert_subset hx (singleton_subset_iff.mpr hyD)) hc
    (mem_insert_of_mem _ rfl) (mem_insert _ _))

variable [HasCountableDispersionSet X]

/-- Under the countable chain condition there are only countably many isolated points. -/
theorem separable_of_ccc
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : SeparableSpace X := by
  obtain ⟨D, hc, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  let I := {x : X | IsOpen ({x} : Set X)}
  have hi : I.Countable := by
    have hs := hccc ((fun x : X ↦ ({x} : Set X)) '' I)
      (by rintro _ ⟨x, hx, rfl⟩; exact ⟨hx, singleton_nonempty x⟩)
      (by
        rintro _ ⟨x, _, rfl⟩ _ ⟨y, _, rfl⟩ hne
        exact disjoint_singleton.mpr fun h ↦ hne (congrArg (fun z : X ↦ ({z} : Set X)) h))
    have hinj : Function.Injective (fun x : X ↦ ({x} : Set X)) :=
      fun _ _ h ↦ singleton_eq_singleton_iff.mp h
    refine (hs.preimage hinj).mono ?_
    exact fun x hx ↦ ⟨x, hx, rfl⟩
  refine ⟨⟨D ∪ I, hc.union hi, dense_iff_inter_open.mpr ?_⟩⟩
  rintro U ho ⟨x, hx⟩
  by_cases hm : (U ∩ D).Nonempty
  · exact hm.mono (inter_subset_inter_right _ subset_union_left)
  exact ⟨x, hx, Or.inr (isolated hd ho hx hm)⟩

variable [PreconnectedSpace X]

omit [LocallyConnectedSpace X] [HasCountableDispersionSet X] in
private theorem meets [Nontrivial X] {x : X} (ho : IsOpen ({x} : Set X)) :
    ∃ y ≠ x, y ∈ closure ({x} : Set X) := by
  by_contra! h
  have hc := isClosed_of_closure_subset (s := ({x} : Set X)) fun y hy ↦
    show y = x from by_contra fun hn ↦ h y hn hy
  rcases isClopen_iff.mp ⟨hc, ho⟩ with he | he
  · exact (singleton_nonempty x).ne_empty he
  obtain ⟨y, hy⟩ := exists_ne x
  exact hy (mem_singleton_iff.mp (he.symm ▸ mem_univ y))

omit [LocallyConnectedSpace X] [HasCountableDispersionSet X] in
private theorem hits [Nontrivial X] (hd : IsTotallyDisconnected Dᶜ)
    {x : X} (ho : IsOpen ({x} : Set X)) : ∃ y ∈ D, x ⤳ y := by
  by_cases hx : x ∈ D
  · exact ⟨x, hx, specializes_refl x⟩
  obtain ⟨y, hy, hxy⟩ := meets ho
  exact ⟨y, punctured_subset hd hx ⟨hxy, hy⟩, specializes_iff_mem_closure.mpr hxy⟩

/-- Any countable choice of cover members covering the dispersion set has dense union. -/
theorem weaklyLindelof : WeaklyLindelofSpace X := by
  cases subsingleton_or_nontrivial X
  · exact WeaklyLindelofSpace.of_lindelof
  obtain ⟨D, hc, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  constructor
  intro U ho hu
  obtain ⟨V, hv, hvc, he⟩ := hc.isLindelof.elim_countable_subcover_image
    (c := id) ho (by simp only [id, ← sUnion_eq_biUnion, hu, subset_univ])
  simp only [id, ← sUnion_eq_biUnion] at he
  refine ⟨V, hv, hvc, dense_iff_inter_open.mpr ?_⟩
  rintro W hw ⟨x, hx⟩
  by_cases hm : (W ∩ D).Nonempty
  · obtain ⟨y, hy, hd'⟩ := hm
    exact ⟨y, hy, he hd'⟩
  obtain ⟨y, hy, hxy⟩ := hits hd (isolated hd hw hx hm)
  exact ⟨x, hx, hxy.mem_open (isOpen_sUnion fun v h ↦ ho v (hv h)) (he hy)⟩

/-- The refinement members meeting the dispersion set cover the entire space. -/
theorem lindelof [h : MetaLindelofSpace X] : LindelofSpace X := by
  cases subsingleton_or_nontrivial X
  · infer_instance
  obtain ⟨D, hc, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  refine ⟨isLindelof_of_countable_subcover fun U ho hu ↦ ?_⟩
  obtain ⟨V, hv, hp⟩ := h.refineCover (range U) (forall_mem_range.mpr ho)
    (by rw [sUnion_range]; exact univ_subset_iff.mp hu)
  let S := ⋃ y ∈ D, {v ∈ V 0 | y ∈ v}
  have hs : S.Countable := hc.biUnion fun y _ ↦ hp y
  have sub (v : S) : v.val ∈ V 0 := by
    obtain ⟨_, _, hm⟩ := mem_iUnion₂.mp v.property
    exact hm.1
  have href (v : S) : ∃ i, v.val ⊆ U i := by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := (hv 0).refines _ (sub v)
    exact ⟨i, hi⟩
  choose f hf using href
  have : Countable S := hs.to_subtype
  refine ⟨range f, countable_range _, fun x _ ↦ ?_⟩
  have hit (x : X) : ∃ v ∈ V 0, x ∈ v :=
    mem_sUnion.mp (show x ∈ ⋃₀ V 0 by rw [(hv 0).cover]; exact mem_univ _)
  suffices ∃ v ∈ S, x ∈ v by
    obtain ⟨v, hvS, hx⟩ := this
    exact mem_iUnion₂.mpr ⟨_, mem_range_self ⟨v, hvS⟩, hf ⟨v, hvS⟩ hx⟩
  obtain ⟨v, hvV, hx⟩ := hit x
  by_cases hm : (v ∩ D).Nonempty
  · obtain ⟨y, hyv, hy⟩ := hm
    exact ⟨v, mem_iUnion₂.mpr ⟨y, hy, hvV, hyv⟩, hx⟩
  obtain ⟨y, hy, hxy⟩ := hits hd (isolated hd ((hv 0).isOpen v hvV) hx hm)
  obtain ⟨w, hw, hyw⟩ := hit y
  exact ⟨w, mem_iUnion₂.mpr ⟨y, hy, hw, hyw⟩, hxy.mem_open ((hv 0).isOpen w hw) hyw⟩

/-- Disjoint neighbourhoods of closed discrete points meet the dispersion
set in disjoint nonempty sets. -/
theorem countableExtent [CollectionwiseHausdorffSpace X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  refine countableExtent_iff.mpr fun S hs hds ↦ ?_
  cases subsingleton_or_nontrivial X
  · exact to_countable _
  obtain ⟨D, hc, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  obtain ⟨U, ho, hu, hp⟩ := CollectionwiseHausdorffSpace.expand S hs hds
  have hex (p : S) : (U p ∩ D).Nonempty := by
    by_contra hm
    obtain ⟨y, hy, hpy⟩ := meets (isolated hd (ho p) (hu p) hm)
    have : DiscreteTopology S := isDiscrete_iff_discreteTopology.mp hds
    have hcl : IsClosed ({p.val} : Set X) := by
      simpa only [image_singleton] using
        hs.isClosedEmbedding_subtypeVal.isClosedMap _ (isClosed_singleton (x := p))
    exact hy (hcl.closure_eq ▸ hpy : y ∈ ({p.val} : Set X))
  choose f hf using hex
  have : Countable D := hc.to_subtype
  refine countable_coe_iff.mp (Function.Injective.countable
    (f := fun p : S ↦ (⟨f p, (hf p).2⟩ : D)) ?_)
  intro p q he
  by_contra hn
  exact disjoint_left.mp (hp hn) (hf p).1
    ((show f p = f q from congrArg Subtype.val he).symm ▸ (hf q).1)

end TopologyByExample.DispersionOpenCovers
