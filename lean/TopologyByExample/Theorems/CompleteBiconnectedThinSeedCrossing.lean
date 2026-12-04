/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedData
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.Order.IntermediateValue

/-!
# Closed interfaces in the thin-seed crossing argument

These lemmas isolate the Baire localization and connected-fiber steps of the
crossing argument for continuous binary colorings.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.Conj5ThinSeed

section ClosedCover

variable {X : Type*} [TopologicalSpace X]

/-- A connected set avoiding the interface of a closed cover stays on one side. -/
theorem subset_left_of_closed_cover {S A B : Set X} (hS : IsPreconnected S)
    (hA : IsClosed A) (hB : IsClosed B) (hcover : S ⊆ A ∪ B)
    (havoid : ∀ x ∈ S, x ∉ A ∩ B) (hstart : (S ∩ A).Nonempty) : S ⊆ A := by
  obtain ⟨x, hxS, hxA⟩ := hstart
  intro y hyS
  by_contra hyA
  have hxB : x ∉ B := fun h ↦ havoid x hxS ⟨hxA, h⟩
  have hcomp : S ⊆ Bᶜ ∪ Aᶜ := by
    intro z hz
    by_cases hzB : z ∈ B
    · exact Or.inr (fun hzA ↦ havoid z hz ⟨hzA, hzB⟩)
    · exact Or.inl hzB
  obtain ⟨z, hzS, hzB, hzA⟩ := hS Bᶜ Aᶜ hB.isOpen_compl hA.isOpen_compl hcomp
    ⟨x, hxS, hxB⟩ ⟨y, hyS, hyA⟩
  exact (hcover hzS).elim hzA hzB

/-- A countable closed cover of a nonempty Baire subspace has a locally unique
covering member on some nonempty relative open set. -/
theorem exists_open_localization {H : Set X} [BaireSpace H] (hH : H.Nonempty)
    (D : ℕ → Set X) (hD : ∀ n, IsClosed (D n)) (hcover : H ⊆ ⋃ n, D n) :
    ∃ (n : ℕ) (U : Set X), IsOpen U ∧ (H ∩ U).Nonempty ∧ H ∩ U ⊆ D n := by
  have : Nonempty H := hH.to_subtype
  have hc : ∀ n, IsClosed (Subtype.val ⁻¹' D n : Set H) :=
    fun n ↦ (hD n).preimage continuous_subtypeVal
  have hcov : (⋃ n, (Subtype.val ⁻¹' D n : Set H)) = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hcover x.property)
    exact mem_iUnion.mpr ⟨n, hn⟩
  obtain ⟨n, hn⟩ := nonempty_interior_of_iUnion_of_closed hc hcov
  obtain ⟨U, hU, heq⟩ := isOpen_induced_iff.mp
    (isOpen_interior : IsOpen (interior (Subtype.val ⁻¹' D n : Set H)))
  refine ⟨n, U, hU, ?_, ?_⟩
  · obtain ⟨x, hx⟩ := hn
    refine ⟨x, x.property, ?_⟩
    change x ∈ Subtype.val ⁻¹' U
    rw [heq]
    exact hx
  · rintro x ⟨hxH, hxU⟩
    have hx : (⟨x, hxH⟩ : H) ∈ interior (Subtype.val ⁻¹' D n : Set H) := by
      rw [← heq]
      exact hxU
    exact (interior_subset : interior (Subtype.val ⁻¹' D n : Set H) ⊆
      Subtype.val ⁻¹' D n) hx

/-- A closed binary cover whose only possible interface is one interior point
cannot change color twice along an interval. -/
theorem interval_subset_of_closed_cover {A B : Set ℝ} (hA : IsClosed A) (hB : IsClosed B)
    {a t b : ℝ} (hat : a < t) (htb : t < b) (hcover : Icc a b ⊆ A ∪ B)
    (hinterface : ∀ x ∈ Icc a b, x ∈ A ∩ B → x = t) (ha : a ∈ A) (hb : b ∈ A) :
    Icc a b ⊆ A := by
  have hl : Ico a t ⊆ A := subset_left_of_closed_cover isPreconnected_Ico hA hB
    (fun x hx ↦ hcover ⟨hx.1, hx.2.le.trans htb.le⟩)
    (fun x hx h ↦ hx.2.ne (hinterface x ⟨hx.1, hx.2.le.trans htb.le⟩ h))
    ⟨a, ⟨le_rfl, hat⟩, ha⟩
  have hr : Ioc t b ⊆ A := subset_left_of_closed_cover isPreconnected_Ioc hA hB
    (fun x hx ↦ hcover ⟨hat.le.trans hx.1.le, hx.2⟩)
    (fun x hx h ↦ hx.1.ne' (hinterface x ⟨hat.le.trans hx.1.le, hx.2⟩ h))
    ⟨b, ⟨htb, le_rfl⟩, hb⟩
  have hm : t ∈ A := by
    apply (closure_minimal hl hA)
    rw [closure_Ico hat.ne]
    exact ⟨hat.le, le_rfl⟩
  intro x hx
  rcases lt_trichotomy x t with h | rfl | h
  · exact hl ⟨hx.1, h⟩
  · exact hm
  · exact hr ⟨h, hx.2⟩

/-- If both horizontal anchors have one color, vertical connectedness fills
an entire rectangle with that color when the interface is confined to a graph. -/
theorem rectangle_subset_of_closed_cover {A B : Set (X × ℝ)}
    (hA : IsClosed A) (hB : IsClosed B) {U : Set X} {a b : ℝ} {g : X → ℝ}
    (hbound : ∀ x ∈ U, a < g x ∧ g x < b) (hcover : U ×ˢ Icc a b ⊆ A ∪ B)
    (hinterface : ∀ p ∈ U ×ˢ Icc a b, p ∈ A ∩ B → p.2 = g p.1)
    (ha : ∀ x ∈ U, (x, a) ∈ A) (hb : ∀ x ∈ U, (x, b) ∈ A) :
    U ×ˢ Icc a b ⊆ A := by
  rintro ⟨x, t⟩ ⟨hx, ht⟩
  have hc : Continuous (fun y : ℝ ↦ (x, y)) := continuous_const.prodMk continuous_id
  exact interval_subset_of_closed_cover (hA.preimage hc) (hB.preimage hc)
    (hbound x hx).1 (hbound x hx).2 (fun y hy ↦ hcover ⟨hx, hy⟩)
    (fun y hy h ↦ hinterface (x, y) ⟨hx, hy⟩ h) (ha x hx) (hb x hx) ht

/-- At a genuine interface confined to a continuous graph, anchors above and
below the graph cannot both lie on the same closed side. -/
theorem not_both_anchors_of_graph_interface {A B : Set (X × ℝ)}
    (hA : IsClosed A) (hB : IsClosed B) {U : Set X} (hU : IsOpen U)
    {c : X} (hc : c ∈ U) {g : X → ℝ} (hg : ContinuousAt g c)
    {α a b β : ℝ} (hα : α < a) (ha : a < g c) (hb : g c < b) (hβ : b < β)
    (hcover : U ×ˢ Ioo α β ⊆ A ∪ B)
    (hinterface : ∀ p ∈ U ×ˢ Ioo α β, p ∈ A ∩ B → p.2 = g p.1)
    (hp : (c, g c) ∈ closure (B \ A)) : ¬((c, a) ∈ A ∧ (c, b) ∈ A) := by
  rintro ⟨hca, hcb⟩
  have hcaB : (c, a) ∉ B := fun h ↦ ha.ne
    (hinterface (c, a) ⟨hc, hα, ha.trans (hb.trans hβ)⟩ ⟨hca, h⟩)
  have hcbB : (c, b) ∉ B := fun h ↦ hb.ne'
    (hinterface (c, b) ⟨hc, hα.trans (ha.trans hb), hβ⟩ ⟨hcb, h⟩)
  have hcaN : {x : X | (x, a) ∉ B} ∈ 𝓝 c :=
    ((hB.isOpen_compl).preimage (continuous_id.prodMk continuous_const)).mem_nhds hcaB
  have hcbN : {x : X | (x, b) ∉ B} ∈ 𝓝 c :=
    ((hB.isOpen_compl).preimage (continuous_id.prodMk continuous_const)).mem_nhds hcbB
  have hN : {x : X | x ∈ U ∧ (x, a) ∉ B ∧ (x, b) ∉ B ∧ a < g x ∧ g x < b} ∈ 𝓝 c := by
    filter_upwards [hU.mem_nhds hc, hcaN, hcbN, hg (Ioo_mem_nhds ha hb)]
      with x hx hxA hxB hxg
    exact ⟨hx, hxA, hxB, hxg⟩
  obtain ⟨V, hVsub, hVopen, hcV⟩ := mem_nhds_iff.mp hN
  have hfill : V ×ˢ Icc a b ⊆ A := rectangle_subset_of_closed_cover hA hB
    (fun x hx ↦ (hVsub hx).2.2.2)
    (fun p hp ↦ hcover ⟨(hVsub hp.1).1, hα.trans_le hp.2.1, hp.2.2.trans_lt hβ⟩)
    (fun p hp h ↦ hinterface p
      ⟨(hVsub hp.1).1, hα.trans_le hp.2.1, hp.2.2.trans_lt hβ⟩ h)
    (fun x hx ↦ (hcover ⟨(hVsub hx).1, hα, ha.trans (hb.trans hβ)⟩).resolve_right
      (hVsub hx).2.1)
    (fun x hx ↦ (hcover ⟨(hVsub hx).1, hα.trans (ha.trans hb), hβ⟩).resolve_right
      (hVsub hx).2.2.1)
  obtain ⟨p, hpV, hpB, hpA⟩ := (mem_closure_iff.mp hp) (V ×ˢ Ioo a b)
    (hVopen.prod isOpen_Ioo) ⟨hcV, ha, hb⟩
  exact hpA (hfill ⟨hpV.1, hpV.2.1.le, hpV.2.2.le⟩)

/-- The lower and upper portions of a rectangle have the two specified colors. -/
def OppositeBands (A B : Set (X × ℝ)) (U : Set X) (g : X → ℝ) (a b : ℝ) : Prop :=
  (∀ x ∈ U, ∀ t ∈ Ioo a b, t < g x → (x, t) ∈ A) ∧
  (∀ x ∈ U, ∀ t ∈ Ioo a b, g x < t → (x, t) ∈ B)

/-- Oppositely colored anchors determine the colors of nearby vertical regions
on the two sides of an interface graph. -/
theorem opposite_bands_of_anchors {A B : Set (X × ℝ)}
    (hA : IsClosed A) (hB : IsClosed B) {U : Set X} (hU : IsOpen U)
    {c : X} (hc : c ∈ U) {g : X → ℝ} (hg : ContinuousAt g c)
    {α a b β : ℝ} (hα : α < a) (ha : a < g c) (hb : g c < b) (hβ : b < β)
    (hcover : U ×ˢ Ioo α β ⊆ A ∪ B)
    (hinterface : ∀ p ∈ U ×ˢ Ioo α β, p ∈ A ∩ B → p.2 = g p.1)
    (hca : (c, a) ∈ A) (hcb : (c, b) ∈ B) :
    ∃ V : Set X, IsOpen V ∧ c ∈ V ∧ V ⊆ U ∧ OppositeBands A B V g a b := by
  have hcaB : (c, a) ∉ B := fun h ↦ ha.ne
    (hinterface (c, a) ⟨hc, hα, ha.trans (hb.trans hβ)⟩ ⟨hca, h⟩)
  have hcbA : (c, b) ∉ A := fun h ↦ hb.ne'
    (hinterface (c, b) ⟨hc, hα.trans (ha.trans hb), hβ⟩ ⟨h, hcb⟩)
  have hcaN : {x : X | (x, a) ∉ B} ∈ 𝓝 c :=
    (hB.isOpen_compl.preimage (continuous_id.prodMk continuous_const)).mem_nhds hcaB
  have hcbN : {x : X | (x, b) ∉ A} ∈ 𝓝 c :=
    (hA.isOpen_compl.preimage (continuous_id.prodMk continuous_const)).mem_nhds hcbA
  have hN : {x : X | x ∈ U ∧ (x, a) ∉ B ∧ (x, b) ∉ A ∧ a < g x ∧ g x < b} ∈ 𝓝 c := by
    filter_upwards [hU.mem_nhds hc, hcaN, hcbN, hg (Ioo_mem_nhds ha hb)]
      with x hx hxA hxB hxg
    exact ⟨hx, hxA, hxB, hxg⟩
  obtain ⟨V, hVsub, hVopen, hcV⟩ := mem_nhds_iff.mp hN
  refine ⟨V, hVopen, hcV, fun x hx ↦ (hVsub hx).1, ?_, ?_⟩
  · intro x hx t ht htg
    have hbnd := (hVsub hx).2.2.2
    have hline : Continuous (fun y : ℝ ↦ (x, y)) := continuous_const.prodMk continuous_id
    have hcov : Ico a (g x) ⊆ (fun y ↦ (x, y)) ⁻¹' A ∪ (fun y ↦ (x, y)) ⁻¹' B :=
      fun y hy ↦ hcover ⟨(hVsub hx).1, hα.trans_le hy.1, hy.2.trans (hbnd.2.trans hβ)⟩
    have hav : ∀ y ∈ Ico a (g x), y ∉ ((fun y ↦ (x, y)) ⁻¹' A ∩
        (fun y ↦ (x, y)) ⁻¹' B) := by
      intro y hy h
      exact hy.2.ne (hinterface (x, y)
        ⟨(hVsub hx).1, hα.trans_le hy.1, hy.2.trans (hbnd.2.trans hβ)⟩ h)
    have hanchor : (x, a) ∈ A :=
      (hcover ⟨(hVsub hx).1, hα, ha.trans (hb.trans hβ)⟩).resolve_right (hVsub hx).2.1
    exact subset_left_of_closed_cover isPreconnected_Ico (hA.preimage hline)
      (hB.preimage hline) hcov hav ⟨a, ⟨le_rfl, hbnd.1⟩, hanchor⟩ ⟨ht.1.le, htg⟩
  · intro x hx t ht hgt
    have hbnd := (hVsub hx).2.2.2
    have hline : Continuous (fun y : ℝ ↦ (x, y)) := continuous_const.prodMk continuous_id
    have hcov : Ioc (g x) b ⊆ (fun y ↦ (x, y)) ⁻¹' B ∪ (fun y ↦ (x, y)) ⁻¹' A := by
      intro y hy
      exact (hcover ⟨(hVsub hx).1, (hα.trans hbnd.1).trans hy.1,
        hy.2.trans_lt hβ⟩).symm
    have hav : ∀ y ∈ Ioc (g x) b, y ∉ ((fun y ↦ (x, y)) ⁻¹' B ∩
        (fun y ↦ (x, y)) ⁻¹' A) := by
      intro y hy h
      exact hy.1.ne' (hinterface (x, y)
        ⟨(hVsub hx).1, (hα.trans hbnd.1).trans hy.1, hy.2.trans_lt hβ⟩ h.symm)
    have hanchor : (x, b) ∈ B :=
      (hcover ⟨(hVsub hx).1, hα.trans (ha.trans hb), hβ⟩).resolve_left (hVsub hx).2.2.1
    exact subset_left_of_closed_cover isPreconnected_Ioc (hB.preimage hline)
      (hA.preimage hline) hcov hav ⟨b, ⟨hbnd.2, le_rfl⟩, hanchor⟩ ⟨hgt, ht.2.le⟩

/-- A genuine closed interface along a continuous graph forces opposite colors
on the two nearby vertical regions. -/
theorem opposite_bands_of_graph_interface {A B : Set (X × ℝ)}
    (hA : IsClosed A) (hB : IsClosed B) {U : Set X} (hU : IsOpen U)
    {c : X} (hc : c ∈ U) {g : X → ℝ} (hg : ContinuousAt g c)
    {α a b β : ℝ} (hα : α < a) (ha : a < g c) (hb : g c < b) (hβ : b < β)
    (hcover : U ×ˢ Ioo α β ⊆ A ∪ B)
    (hinterface : ∀ p ∈ U ×ˢ Ioo α β, p ∈ A ∩ B → p.2 = g p.1)
    (hpA : (c, g c) ∈ closure (A \ B)) (hpB : (c, g c) ∈ closure (B \ A)) :
    ∃ V : Set X, IsOpen V ∧ c ∈ V ∧ V ⊆ U ∧
      (OppositeBands A B V g a b ∨ OppositeBands B A V g a b) := by
  have hl := hcover (show (c, a) ∈ U ×ˢ Ioo α β from
    ⟨hc, hα, ha.trans (hb.trans hβ)⟩)
  have hr := hcover (show (c, b) ∈ U ×ˢ Ioo α β from
    ⟨hc, hα.trans (ha.trans hb), hβ⟩)
  rcases hl with hl | hl
  · have hrB : (c, b) ∈ B := hr.resolve_left fun hrA ↦
      not_both_anchors_of_graph_interface hA hB hU hc hg hα ha hb hβ hcover hinterface hpB
        ⟨hl, hrA⟩
    obtain ⟨V, hV, hcV, hVU, hbands⟩ :=
      opposite_bands_of_anchors hA hB hU hc hg hα ha hb hβ hcover hinterface hl hrB
    exact ⟨V, hV, hcV, hVU, Or.inl hbands⟩
  · have hcover' : U ×ˢ Ioo α β ⊆ B ∪ A := fun p hp ↦ (hcover hp).symm
    have hinterface' : ∀ p ∈ U ×ˢ Ioo α β, p ∈ B ∩ A → p.2 = g p.1 :=
      fun p hp h ↦ hinterface p hp h.symm
    have hrA : (c, b) ∈ A := hr.resolve_right fun hrB ↦
      not_both_anchors_of_graph_interface hB hA hU hc hg hα ha hb hβ hcover' hinterface' hpA
        ⟨hl, hrB⟩
    obtain ⟨V, hV, hcV, hVU, hbands⟩ :=
      opposite_bands_of_anchors hB hA hU hc hg hα ha hb hβ hcover' hinterface' hl hrA
    exact ⟨V, hV, hcV, hVU, Or.inr hbands⟩

end ClosedCover

end TopologyByExample.Conj5ThinSeed
