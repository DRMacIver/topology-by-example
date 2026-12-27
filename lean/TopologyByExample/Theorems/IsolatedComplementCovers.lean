/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Paracompactness
import Mathlib.Tactic.TypeStar

/-!
# Refining covers near a retract with isolated complement

Intersect the inverse images of a refining cover of the retract with
the corresponding original open sets. The remaining points form a
closed set of isolated points. Their singletons can be added without
destroying local finiteness or point finiteness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.IsolatedComplement

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {p : Y → X} {s : X → Y}

private def pointFinite {Z : Type*} (V : Set (Set Z)) :=
  ∀ z, {v : V | z ∈ (v : Set Z)}.Finite

private theorem locallyFinite_singletons {D : Set Y} (hc : IsClosed D)
    (ho : ∀ y ∈ D, IsOpen ({y} : Set Y)) :
    LocallyFinite (fun y : D ↦ ({y.val} : Set Y)) := by
  intro y
  by_cases hy : y ∈ D
  · refine ⟨_, (ho y hy).mem_nhds rfl, (finite_singleton (⟨y, hy⟩ : D)).subset ?_⟩
    rintro d ⟨z, hzd, hzy⟩
    exact Subtype.ext ((show z = d.val from hzd).symm.trans hzy)
  refine ⟨_, hc.isOpen_compl.mem_nhds hy, finite_empty.subset ?_⟩
  rintro d ⟨z, (h : z = d.val), hz⟩
  exact (hz (h.symm ▸ d.property)).elim

variable (hp : Continuous p) (hs : IsClosedEmbedding s) (he : LeftInverse p s)
  (hi : ∀ y ∉ range s, IsOpen ({y} : Set Y))

include hp hs he hi

private theorem lift_refinement (strong : Bool) {U : Set (Set Y)}
    (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ)
    (h : ∀ W : Set (Set X), W = (s ⁻¹' ·) '' U →
      (∀ w ∈ W, IsOpen w) → ⋃₀ W = univ →
      ∃ V : Set (Set X), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧
        (if strong then LocallyFinite (fun v : V ↦ v.val) else pointFinite V) ∧
        ∀ v ∈ V, ∃ w ∈ W, v ⊆ w) :
    ∃ T : Set (Set Y), (∀ t ∈ T, IsOpen t) ∧ ⋃₀ T = univ ∧
      (if strong then LocallyFinite (fun t : T ↦ t.val) else pointFinite T) ∧
      ∀ t ∈ T, ∃ u ∈ U, t ⊆ u := by
  have cover (y : Y) : ∃ u ∈ U, y ∈ u :=
    mem_sUnion.mp (hc.symm ▸ mem_univ y : y ∈ ⋃₀ U)
  obtain ⟨V, hv, hw, hf, hr⟩ := h _ rfl
    (by rintro _ ⟨u, hu, rfl⟩; exact (ho _ hu).preimage hs.continuous)
    (eq_univ_of_forall fun x ↦ by
      obtain ⟨u, hu, hx⟩ := cover (s x)
      exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hu, hx⟩)
  have chooseU (v : V) : ∃ u ∈ U, v.val ⊆ s ⁻¹' u := by
    obtain ⟨_, ⟨u, hu, rfl⟩, hsub⟩ := hr _ v.property
    exact ⟨u, hu, hsub⟩
  choose f hfu hfs using chooseU
  let B (v : V) := (p ⁻¹' v.val) ∩ f v
  have hb (v : V) : IsOpen (B v) := ((hv _ v.property).preimage hp).inter (ho _ (hfu v))
  have hx (x : X) : s x ∈ ⋃ v, B v := by
    obtain ⟨v, h, hx⟩ := mem_sUnion.mp (hw.symm ▸ mem_univ x : x ∈ ⋃₀ V)
    exact mem_iUnion.mpr ⟨⟨v, h⟩, show p (s x) ∈ v from (he x).symm ▸ hx, hfs ⟨v, h⟩ hx⟩
  let D := (⋃ v, B v)ᶜ
  have hd (y : Y) (hy : y ∈ D) : IsOpen ({y} : Set Y) :=
    hi y (by rintro ⟨x, rfl⟩; exact hy (hx x))
  have hl := locallyFinite_singletons (isOpen_iUnion hb).isClosed_compl hd
  let G := Sum.elim B (fun d : D ↦ ({d.val} : Set Y))
  refine ⟨range G, forall_mem_range.mpr ?_, ?_, ?_, forall_mem_range.mpr ?_⟩
  · rintro (v | d)
    · exact hb v
    exact hd _ d.property
  · rw [sUnion_range]
    refine eq_univ_of_forall fun y ↦ ?_
    by_cases hy : y ∈ D
    · exact mem_iUnion.mpr ⟨.inr ⟨y, hy⟩, rfl⟩
    obtain ⟨v, hvy⟩ := mem_iUnion.mp (not_not.mp hy)
    exact mem_iUnion.mpr ⟨.inl v, hvy⟩
  · split
    · rename_i hstrong
      rw [ite_eq_left hstrong] at hf
      have hl' : LocallyFinite B :=
        (hf.preimage_continuous hp).subset fun _ ↦ inter_subset_left
      exact (hl'.sumElim hl).on_range
    rename_i hstrong
    rw [ite_eq_right hstrong] at hf
    intro y
    have hfin : {i | y ∈ G i}.Finite := finite_preimage_inl_and_inr.mp
      ⟨(hf (p y)).subset (fun _ h ↦ h.1), hl.point_finite y⟩
    apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply (hfin.image G).subset
    rintro _ ⟨⟨_, ⟨i, rfl⟩⟩, h, rfl⟩
    exact ⟨i, h, rfl⟩
  rintro (v | d)
  · exact ⟨_, hfu v, inter_subset_right⟩
  obtain ⟨u, hu, hd⟩ := cover d.val
  exact ⟨u, hu, singleton_subset_iff.mpr hd⟩

/-- A closed retract with isolated complement agrees with the whole space
on paracompactness, metacompactness and their countable variants. -/
theorem covering_iff :
    (ParacompactSpace Y ↔ ParacompactSpace X) ∧
      (CountablyParacompactSpace Y ↔ CountablyParacompactSpace X) ∧
      (MetacompactSpace Y ↔ MetacompactSpace X) ∧
      (CountablyMetacompactSpace Y ↔ CountablyMetacompactSpace X) := by
  refine ⟨⟨fun _ ↦ hs.paracompactSpace, fun h ↦ paracompactSpace_iff_sets.mpr ?_⟩,
    ⟨fun _ ↦ hs.countablyParacompactSpace, fun h ↦ ⟨?_⟩⟩,
    ⟨fun _ ↦ hs.metacompactSpace, fun h ↦ ⟨?_⟩⟩,
    ⟨fun _ ↦ hs.countablyMetacompactSpace, fun h ↦ ⟨?_⟩⟩⟩
  · intro U ho hc
    exact lift_refinement hp hs he hi true ho hc fun W _ ↦ paracompactSpace_iff_sets.mp h W
  · intro U hu ho hc
    exact lift_refinement hp hs he hi true ho hc fun W hw ↦
      h.locallyFinite_refinement W (hw ▸ hu.image _)
  · intro U ho hc
    exact lift_refinement hp hs he hi false ho hc fun W _ ↦ h.pointFinite_refinement W
  intro U hu ho hc
  exact lift_refinement hp hs he hi false ho hc fun W hw ↦
    h.pointFinite_refinement W (hw ▸ hu.image _)

end TopologyByExample.IsolatedComplement
