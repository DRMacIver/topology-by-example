/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryCore

/-!
# Scott products with a core-compact factor

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A directed open cover of an open set has one member covering any set way below it. -/
theorem WayBelowOpen.directed_cover {V U : Set X} (h : WayBelowOpen V U)
    {S : Set (Set X)} (hn : S.Nonempty) (hd : DirectedOn (· ⊆ ·) S)
    (ho : ∀ W ∈ S, IsOpen W) (hc : U ⊆ ⋃₀ S) : ∃ W ∈ S, V ⊆ W := by
  obtain ⟨F, hf, hfin, hcov⟩ := h.2 S ho hc
  have step (T : Set (Set X)) (ht : T.Finite) (hs : T ⊆ S) : ∃ W ∈ S, ⋃₀ T ⊆ W := by
    induction T, ht using Set.Finite.induction_on with
    | empty =>
      obtain ⟨W, hw⟩ := hn
      exact ⟨W, hw, by simp⟩
    | @insert a T _ _ ih =>
      obtain ⟨W, hw, he⟩ := ih ((subset_insert _ _).trans hs)
      obtain ⟨Z, hz, ha, hwz⟩ := hd a (hs (mem_insert _ _)) W hw
      exact ⟨Z, hz, by rw [sUnion_insert]; exact union_subset ha (he.trans hwz)⟩
  obtain ⟨W, hw, he⟩ := step F hfin hf
  exact ⟨W, hw, hcov.trans he⟩

/-- For a separately Scott-open relation, the sections in a core-compact Scott space
which dominate a fixed open set in the way-below relation form a Scott-open family. -/
theorem isScottOpenSpec_wayBelow [CoreCompactSpace X] [ScottTopologySpace X]
    {R : X → Y → Prop} (hx : ∀ y, IsScottOpenSpec {x | R x y})
    (hy : ∀ x, IsScottOpenSpec {y | R x y}) (V : Set X) :
    IsScottOpenSpec {y | WayBelowOpen V {x | R x y}} := by
  let A (y : Y) := {x | R x y}
  have ho (y) : IsOpen (A y) := (ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mpr (hx y)
  have hm {y z} (h : SpecLE y z) : A y ⊆ A z :=
    fun x hxy ↦ isSaturated_iff_forall_specLE.mp (hy x).1 _ hxy _ h
  refine ⟨isSaturated_iff_forall_specLE.mpr fun y (h : WayBelowOpen V (A y)) z h' ↦
    h.mono Subset.rfl (hm h'), ?_⟩
  intro D hn hd s hs hv
  obtain ⟨W, -, hvw, hws⟩ := CoreCompactSpace.interpolate (ho s) hv
  have hc : A s ⊆ ⋃₀ (A '' D) := by
    intro x hxs
    obtain ⟨d, hD, hdx⟩ := (hy x).2 D hn hd s hs hxs
    exact mem_sUnion.mpr ⟨A d, ⟨d, hD, rfl⟩, hdx⟩
  have hdir : DirectedOn (· ⊆ ·) (A '' D) := by
    rintro _ ⟨x, hx', rfl⟩ _ ⟨y, hy', rfl⟩
    obtain ⟨z, hz, hxz, hyz⟩ := hd x hx' y hy'
    exact ⟨A z, ⟨z, hz, rfl⟩, hm hxz, hm hyz⟩
  obtain ⟨_, ⟨d, hd', rfl⟩, hw⟩ :=
    hws.directed_cover (hn.image A) hdir (by rintro _ ⟨y, -, rfl⟩; exact ho y) hc
  exact ⟨d, hd', hvw.mono Subset.rfl hw⟩

private theorem prod_le {x y : X × Y} :
    SpecLE x y ↔ SpecLE x.1 y.1 ∧ SpecLE x.2 y.2 := by
  cases x
  cases y
  simp only [specLE_iff_specializes, specializes_prod]

/-- Continuous images preserve directedness in the specialisation preorder. -/
theorem directed_image_spec {f : X → Y} (hf : Continuous f) {D : Set X}
    (hd : DirectedOn SpecLE D) : DirectedOn SpecLE (f '' D) := by
  rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
  obtain ⟨z, hz, hxz, hyz⟩ := hd x hx y hy
  exact ⟨_, ⟨z, hz, rfl⟩, hxz.map hf, hyz.map hf⟩

private theorem proj_hits [ScottTopologySpace X] {D : Set Y} (hn : D.Nonempty)
    (hd : DirectedOn SpecLE D) (f : Y → X) (hf : Continuous f)
    {s : X} (hs : IsSpecLUB (f '' D) s) {U : Set X} (ho : IsOpen U) (hu : s ∈ U) :
    ∃ d ∈ D, f d ∈ U := by
  have h := directed_image_spec hf hd
  obtain ⟨_, ⟨d, hd', rfl⟩, hu'⟩ := ((ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mp ho).2
    _ (hn.image f) h _ hs hu
  exact ⟨d, hd', hu'⟩

/-- Scott-open sets pull back along continuous maps preserving nonempty suprema. -/
theorem IsScottOpenSpec.preimage_of_lub {U : Set Y} (h : IsScottOpenSpec U) (f : X → Y)
    (hf : Continuous f)
    (hs : ∀ D : Set X, D.Nonempty → ∀ s, IsSpecLUB D s → IsSpecLUB (f '' D) (f s)) :
    IsScottOpenSpec (f ⁻¹' U) := by
  refine ⟨isSaturated_iff_forall_specLE.mpr fun x hx y hxy ↦
    isSaturated_iff_forall_specLE.mp h.1 _ hx _ (hxy.map hf), ?_⟩
  intro D hn hd s hsup hu
  have hdir := directed_image_spec hf hd
  obtain ⟨_, ⟨d, hd', rfl⟩, hdU⟩ := h.2 _ (hn.image f) hdir _ (hs D hn s hsup) hu
  exact ⟨d, hd', hdU⟩

/-- Products of two Scott spaces are Scott if the first factor is core-compact. -/
theorem scott_prod_of_coreCompact_left [ScottTopologySpace X] [ScottTopologySpace Y]
    [CoreCompactSpace X] : ScottTopologySpace (X × Y) where
  isOpen_iff_isScottOpenSpec U := by
    constructor
    · intro ho
      refine ⟨IsOpen.isSaturated ho, ?_⟩
      intro D hn hd s hs hu
      obtain ⟨A, B, ha, hb, hsa, hsb, he⟩ := isOpen_prod_iff.mp ho _ _ hu
      have hl : IsSpecLUB (Prod.fst '' D) s.1 := by
        refine ⟨?_, fun a h ↦ (prod_le.mp (hs.2 (a, s.2) fun d hd' ↦ prod_le.mpr
          ⟨h _ ⟨d, hd', rfl⟩, (prod_le.mp (hs.1 d hd')).2⟩)).1⟩
        rintro _ ⟨x, hx, rfl⟩
        exact (prod_le.mp (hs.1 x hx)).1
      have hr : IsSpecLUB (Prod.snd '' D) s.2 := by
        refine ⟨?_, fun b h ↦ (prod_le.mp (hs.2 (s.1, b) fun d hd' ↦ prod_le.mpr
          ⟨(prod_le.mp (hs.1 d hd')).1, h _ ⟨d, hd', rfl⟩⟩)).2⟩
        rintro _ ⟨x, hx, rfl⟩
        exact (prod_le.mp (hs.1 x hx)).2
      obtain ⟨x, hx, hx'⟩ := proj_hits hn hd Prod.fst continuous_fst hl ha hsa
      obtain ⟨y, hy, hy'⟩ := proj_hits hn hd Prod.snd continuous_snd hr hb hsb
      obtain ⟨z, hz, hxz, hyz⟩ := hd x hx y hy
      exact ⟨z, hz, he ⟨specLE_iff_forall_isOpen.mp (prod_le.mp hxz).1 A ha hx',
        specLE_iff_forall_isOpen.mp (prod_le.mp hyz).2 B hb hy'⟩⟩
    intro h
    have ha (y : Y) : IsScottOpenSpec {x | (x, y) ∈ U} := by
      apply h.preimage_of_lub (fun x ↦ (x, y)) (continuous_id.prodMk continuous_const)
      rintro D ⟨a, ha⟩ s hs
      refine ⟨?_, fun z hz ↦ prod_le.mpr ⟨hs.2 _ fun x hx ↦
        (prod_le.mp (hz _ ⟨x, hx, rfl⟩)).1, (prod_le.mp (hz _ ⟨a, ha, rfl⟩)).2⟩⟩
      rintro _ ⟨x, hx, rfl⟩
      exact prod_le.mpr ⟨hs.1 x hx, specLE_refl _⟩
    have hb (x : X) : IsScottOpenSpec {y | (x, y) ∈ U} := by
      apply h.preimage_of_lub (fun y ↦ (x, y)) (continuous_const.prodMk continuous_id)
      rintro D ⟨a, ha'⟩ s hs
      refine ⟨?_, fun z hz ↦ prod_le.mpr ⟨(prod_le.mp (hz _ ⟨a, ha', rfl⟩)).1,
        hs.2 _ fun y hy ↦ (prod_le.mp (hz _ ⟨y, hy, rfl⟩)).2⟩⟩
      rintro _ ⟨y, hy, rfl⟩
      exact prod_le.mpr ⟨specLE_refl _, hs.1 y hy⟩
    apply isOpen_prod_iff.mpr
    intro x y hxy
    obtain ⟨V, hv, hx, hv'⟩ := CoreCompactSpace.exists_wayBelowOpen _
      ((ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mpr (ha y)) x hxy
    have hw := (ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mpr
      (isScottOpenSpec_wayBelow (R := fun a b ↦ (a, b) ∈ U) ha hb V)
    exact ⟨V, _, hv, hw, hx, hv', fun p hp ↦ hp.2.1 hp.1⟩

/-- Products of two Scott spaces are Scott if the second factor is core-compact. -/
theorem scott_prod_of_coreCompact_right [ScottTopologySpace X] [ScottTopologySpace Y]
    [CoreCompactSpace Y] : ScottTopologySpace (X × Y) :=
  (Homeomorph.scottTopologySpace_iff (_root_.Homeomorph.prodComm X Y)).mpr
    scott_prod_of_coreCompact_left

end TopologyByExample
