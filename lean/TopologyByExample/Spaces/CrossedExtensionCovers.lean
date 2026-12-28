/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CrossedExtension
public import TopologyByExample.Theorems.Refinements

/-!
# Open refinements on the crossed extension

First refine on the original space. At any point in the columns, only the
finitely many roots among its ancestors can contribute members of the lifted
refinement. A separate point-finite family covers the columns.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*}

/-- At the bottom of each column take a cover member and restrict it to the
cone of its descendants. Only ancestors can contribute to the order. -/
theorem CrossedColumns.metacompact {R : Type*} : MetacompactSpace (CrossedColumns R) := by
  constructor
  intro U ho hc
  choose A ha hx using fun p ↦ Refinements.member hc (mk p ⊥)
  let f (p : Label R) := A p ∩ cone p
  refine ⟨range f, forall_mem_range.mpr (fun p ↦ (ho _ (ha p)).inter (isOpen_cone p)),
    eq_univ_of_forall fun z ↦ ?_, fun z ↦ ?_, ?_⟩
  · have hle : mk z.label ⊥ ≤ z := Or.inl ⟨rfl, bot_le⟩
    exact mem_sUnion.mpr ⟨_, mem_range_self z.label,
      specLE_iff_forall_isOpen.mp (spec_iff.mpr hle) _ (ho _ (ha z.label)) (hx z.label),
      Label.self_mem_ancestors _⟩
  · apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply (z.label.finite_ancestors.image f).subset
    rintro _ ⟨⟨_, ⟨p, rfl⟩⟩, hz, rfl⟩
    exact ⟨p, hz.2, rfl⟩
  · rintro _ ⟨p, rfl⟩
    exact ⟨_, ha p, inter_subset_left⟩

namespace CrossedExtension

open CrossedColumns Refinements

private def roots : CrossedExtension X → Set X
  | base x => {x}
  | col z => {x | Label.root (some x) ∈ z.label.ancestors}

private theorem finite_roots (p : CrossedExtension X) : (roots p).Finite := by
  cases p with
  | base x => exact finite_singleton _
  | col z =>
    have hi : Function.Injective (fun x : X ↦ Label.root (some x)) := by
      intro x y h
      simpa using h
    exact z.label.finite_ancestors.preimage hi.injOn

private theorem root_of_mem {p : CrossedExtension X} {U : Set X} (hp : p ∈ expand U) :
    ∃ x ∈ roots p, x ∈ U := by
  cases p with
  | base x => exact ⟨x, rfl, hp⟩
  | col z =>
    obtain ⟨x, hx, hz⟩ := hp
    exact ⟨x, hz, hx⟩

variable [TopologicalSpace X]

private theorem traces {Y : Type*} [TopologicalSpace Y] {f : Y → CrossedExtension X}
    (hf : Continuous f) {U : Set (Set (CrossedExtension X))}
    (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) :
    (∀ v ∈ preimage f '' U, IsOpen v) ∧ ⋃₀ (preimage f '' U) = univ := by
  refine ⟨forall_mem_image.mpr fun u hu ↦ (ho _ hu).preimage hf, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨u, hu, hx⟩ := member hc (f x)
  exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hu, hx⟩

private theorem lift_refinement {U : Set (Set (CrossedExtension X))}
    (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ)
    {V : Set (Set X)} (hv : OpenRefinement (preimage base '' U) V) :
    ∃ W, OpenRefinement U W ∧
      (∀ p, (∀ x ∈ roots p, {v ∈ V | x ∈ v}.Finite) → {w ∈ W | p ∈ w}.Finite) ∧
      (∀ p, (∀ x ∈ roots p, {v ∈ V | x ∈ v}.Countable) → {w ∈ W | p ∈ w}.Countable) := by
  have hu (v : Set X) (h : v ∈ V) : ∃ u ∈ U, v ⊆ base ⁻¹' u := by
    obtain ⟨_, ⟨u, hu, rfl⟩, hs⟩ := hv.refines _ h
    exact ⟨u, hu, hs⟩
  choose! A ha hs using hu
  let f (v : Set X) := expand v ∩ A v
  obtain ⟨ht, ht'⟩ := traces columns.continuous ho hc
  have := CrossedColumns.metacompact (R := X)
  obtain ⟨T, hT, hf⟩ := finite_refinement ht ht'
  let g := image (col : CrossedColumns X → CrossedExtension X)
  let W := f '' V ∪ g '' T
  have hW : OpenRefinement U W := by
    constructor
    · rintro _ (⟨v, h, rfl⟩ | ⟨t, h, rfl⟩)
      · exact (open_expand (hv.isOpen _ h)).inter (ho _ (ha _ h))
      exact open_col (hT.isOpen _ h)
    · refine eq_univ_of_forall fun p ↦ ?_
      cases p with
      | base x =>
        obtain ⟨v, h, hx⟩ := member hv.cover x
        exact mem_sUnion.mpr ⟨_, Or.inl (mem_image_of_mem _ h), hx, hs _ h hx⟩
      | col z =>
        obtain ⟨t, h, hz⟩ := member hT.cover z
        exact mem_sUnion.mpr ⟨_, Or.inr (mem_image_of_mem _ h), mem_image_of_mem col hz⟩
    · rintro _ (⟨v, h, rfl⟩ | ⟨t, h, rfl⟩)
      · exact ⟨_, ha v h, inter_subset_right⟩
      obtain ⟨_, ⟨u, hu', rfl⟩, hg⟩ := hT.refines _ h
      exact ⟨u, hu', image_subset_iff.mpr hg⟩
  have htFin (p : CrossedExtension X) : {w ∈ g '' T | p ∈ w}.Finite := by
    cases p with
    | base x =>
      apply Set.finite_empty.subset
      rintro _ ⟨⟨t, h, rfl⟩, z, _, he⟩
      cases he
    | col z =>
      apply ((hf z).image g).subset
      rintro _ ⟨⟨t, h, rfl⟩, y, hy, he⟩
      cases he
      exact ⟨t, ⟨h, hy⟩, rfl⟩
  have hsub (p : CrossedExtension X) :
      {w ∈ W | p ∈ w} ⊆ (⋃ x ∈ roots p, f '' {v ∈ V | x ∈ v}) ∪ {w ∈ g '' T | p ∈ w} := by
    rintro _ ⟨⟨v, h, rfl⟩ | h, hp⟩
    · obtain ⟨x, hx, hx'⟩ := root_of_mem hp.1
      exact Or.inl (mem_iUnion₂.mpr ⟨x, hx, mem_image_of_mem _ ⟨h, hx'⟩⟩)
    exact Or.inr ⟨h, hp⟩
  refine ⟨W, hW, fun p h ↦ ?_, fun p h ↦ ?_⟩
  · exact (((finite_roots p).biUnion (fun x hx ↦ (h x hx).image f)).union
      (htFin p)).subset (hsub p)
  exact (((finite_roots p).countable.biUnion (fun x hx ↦ (h x hx).image f)).union
    (htFin p).countable).mono (hsub p)

private theorem lift_finite {U : Set (Set (CrossedExtension X))}
    (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ)
    (h : ∃ V : Set (Set X), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧
      (∀ x, {v : V | x ∈ (v : Set X)}.Finite) ∧ ∀ v ∈ V, ∃ u ∈ preimage base '' U, v ⊆ u) :
    ∃ W : Set (Set (CrossedExtension X)), (∀ w ∈ W, IsOpen w) ∧ ⋃₀ W = univ ∧
      (∀ p, {w : W | p ∈ (w : Set (CrossedExtension X))}.Finite) ∧ ∀ w ∈ W, ∃ u ∈ U, w ⊆ u := by
  obtain ⟨V, hv, hv', hf, hr⟩ := h
  obtain ⟨W, hw, hp, _⟩ := lift_refinement ho hc ⟨hv, hv', hr⟩
  refine ⟨W, hw.isOpen, hw.cover, fun p ↦ ?_, hw.refines⟩
  apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
  apply (hp p (fun x _ ↦ ((hf x).image Subtype.val).subset
    fun v h ↦ ⟨⟨v, h.1⟩, h.2, rfl⟩)).subset
  rintro _ ⟨w, h, rfl⟩
  exact ⟨w.property, h⟩

/-- Countable metacompactness is preserved. -/
theorem countablyMetacompact [CountablyMetacompactSpace X] :
    CountablyMetacompactSpace (CrossedExtension X) := by
  constructor
  intro U hu ho hc
  obtain ⟨ht, ht'⟩ := traces original.continuous ho hc
  exact lift_finite ho hc (CountablyMetacompactSpace.pointFinite_refinement _ (hu.image _) ht ht')

/-- Metacompactness is preserved. -/
theorem metacompact [MetacompactSpace X] : MetacompactSpace (CrossedExtension X) := by
  constructor
  intro U ho hc
  obtain ⟨ht, ht'⟩ := traces original.continuous ho hc
  exact lift_finite ho hc (MetacompactSpace.pointFinite_refinement _ ht ht')

/-- The meta-Lindelöf property is preserved. -/
theorem metaLindelof [h : MetaLindelofSpace X] : MetaLindelofSpace (CrossedExtension X) := by
  constructor
  intro U ho hc
  obtain ⟨ht, ht'⟩ := traces original.continuous ho hc
  obtain ⟨V, hv, hf⟩ := h.refineCover _ ht ht'
  obtain ⟨W, hw, _, hp⟩ := lift_refinement ho hc (hv 0)
  exact ⟨fun _ ↦ W, fun _ ↦ hw, fun p ↦ hp p fun x _ ↦ hf x⟩

/-- If the original space admits a sequence of refinements eventually of finite
order at each point, the extension is submetacompact. -/
theorem submetacompact
    (h : ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ →
      ∃ V : ℕ → Set (Set X), (∀ n, OpenRefinement U (V n)) ∧
        ∀ x, ∃ N, ∀ n ≥ N, {v ∈ V n | x ∈ v}.Finite) :
    SubmetacompactSpace (CrossedExtension X) := by
  constructor
  intro U ho hc
  obtain ⟨ht, ht'⟩ := traces original.continuous ho hc
  obtain ⟨V, hv, hf⟩ := h _ ht ht'
  choose N hn using hf
  choose W hw hp _ using fun n ↦ lift_refinement ho hc (hv n)
  refine ⟨W, hw, fun p ↦ ?_⟩
  obtain ⟨n, hn'⟩ := ((finite_roots p).image N).bddAbove
  exact ⟨n, hp n p fun x hx ↦ hn x _ (hn' (mem_image_of_mem N hx))⟩

end CrossedExtension

end TopologyByExample
